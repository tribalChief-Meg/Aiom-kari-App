import User from "../models/userModel.js";
import  asyncHandler  from "../middleware/asyncHandler.js";
import bcrypt from "bcryptjs";
import createToken from "../utils/createToken.js";
import nodemailer from "nodemailer";
import crypto from "crypto";
import jwt from "jsonwebtoken";
import ErrorResponse from "../utils/errorResponse.js";

let userOTPStore = {}; // Temporary storage for user OTPs

// ✅ Create User and Send OTP
const createUser = asyncHandler(async (req, res) => {
  const { username, email, password } = req.body;

  if (!username || !email || !password) {
    throw new ErrorResponse("Please fill in all fields", 400);
  }

  const userExists = await User.findOne({ email });
  if (userExists) {
    throw new ErrorResponse("User already exists", 400);
  }

  const hashedPassword = await bcrypt.hash(password, 10);

  // ✅ Generate 6-digit secure numeric OTP using `crypto`
  const otp = (parseInt(crypto.randomBytes(3).toString("hex"), 16) % 1000000)
    .toString()
    .padStart(6, '0'); // Ensures it's always 6 digits

  // ✅ Setup email transporter
  const transporter = nodemailer.createTransport({
    service: "gmail",
    auth: {
      user: process.env.EMAIL_USER,
      pass: process.env.EMAIL_PASS,
    },
  });

  const mailOptions = {
    from: process.env.EMAIL_USER,
    to: email,
    subject: "Email Verification OTP",
    html: `
      <h2>Email Verification</h2>
      <p>Your OTP for verification is: <strong>${otp}</strong></p>
      <p>This OTP is valid for 5 minutes.</p>
    `,
  };

  // ✅ Send email
  transporter.sendMail(mailOptions, (err) => {
    if (err) {
      console.error("Error sending email:", err);
      throw new ErrorResponse("Error sending verification email", 500);
    }

    // ✅ Store user details temporarily for OTP verification
    userOTPStore[email] = { username, hashedPassword, otp, createdAt: Date.now() };

    res.status(200).json({ message: "OTP sent to your email. Please verify your OTP." });
  });
});

// ✅ Verify OTP
const verifyOTP = asyncHandler(async (req, res) => {
  const { email, otp } = req.body;
  const userData = userOTPStore[email];

  if (!userData) {
    throw new ErrorResponse("Invalid OTP or email.", 400);
  }

  const { username, hashedPassword, otp: storedOtp, createdAt } = userData;

  if (storedOtp !== otp || Date.now() - createdAt > 300000) { // 5 minutes expiry
    throw new ErrorResponse("Invalid or expired OTP.", 400);
  }

  const newUser = new User({ username, email, password: hashedPassword });
  await newUser.save();

  delete userOTPStore[email];
  res.status(201).json({ message: "User registered successfully and verified." });
});

// ✅ Verify Email via Token
const verifyEmail = asyncHandler(async (req, res) => {
  const token = req.query.token;

  if (!token) {
    throw new ErrorResponse("Invalid token", 400);
  }

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    const user = await User.findById(decoded.id);

    if (!user) {
      throw new ErrorResponse("Invalid token", 400);
    }

    user.isVerified = true;
    await user.save();

    res.status(200).send("Email verified successfully");
  } catch (error) {
    throw new ErrorResponse("Invalid token", 400);
  }
});

// ✅ Login User
const loginUser = asyncHandler(async (req, res) => {
  const { email, password } = req.body;

  const user = await User.findOne({ email });

  if (user && await bcrypt.compare(password, user.password)) {
    const token = createToken(user._id);

    res.status(200).json({
      token,
      user: {
        _id: user._id,
        username: user.username,
        email: user.email,
        isAdmin: user.isAdmin,
        isSeller: user.isSeller,
        isSuperAdmin: user.isSuperAdmin,
        pincode: user.pincode,
      },
    });
  } else {
    throw new ErrorResponse("Invalid email or password", 401);
  }
});

// ✅ Logout User
const logoutCurrentUser = asyncHandler(async (req, res) => {
  res.clearCookie("jwt", {
    httpOnly: true,
    secure: process.env.NODE_ENV !== "development",
  });

  res.status(200).json({ message: "Logged out successfully" });
});

// ✅ Fetch All Users
const getAllUsers = asyncHandler(async (req, res) => {
  const users = await User.find({}, "-password"); // Exclude passwords from response
  res.status(200).json(users);
});

// ✅ Add product to favourites
const addToFavourites = asyncHandler(async (req, res) => {
  const user = await User.findById(req.user._id);
  const { productId } = req.body;

  if (!user.favourites.includes(productId)) {
    user.favourites.push(productId);
    await user.save();
    res.status(200).json({ message: "Product added to favourites" });
  } else {
    res.status(400).json({ message: "Product already in favourites" });
  }
});

// ✅ Remove product from favourites
const removeFromFavourites = asyncHandler(async (req, res) => {
  const user = await User.findById(req.user._id);
  const { productId } = req.body;

  user.favourites = user.favourites.filter(
    (id) => id.toString() !== productId.toString()
  );
  await user.save();
  res.status(200).json({ message: "Product removed from favourites" });
});

const getFavourites = asyncHandler(async (req, res) => {
  const user = await User.findById(req.user._id).populate("favourites");
  res.json(user.favourites);
});

export {
  createUser,
  verifyOTP,
  verifyEmail,
  loginUser,
  logoutCurrentUser,
  getAllUsers,
  addToFavourites,
  removeFromFavourites,
  getFavourites 
};
