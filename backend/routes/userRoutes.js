  import express from "express";
  import { authenticate } from "../middleware/authMiddleware.js";  // ✅ Corrected path (middleware, not middlewares)
  import {
    createUser,
    loginUser,
    logoutCurrentUser,
    verifyEmail,
    verifyOTP,
    getAllUsers,
    addToFavourites,
    removeFromFavourites,
    getFavourites
  } from "../controllers/userController.js";

  const router = express.Router();

  // ✅ User registration and verification
  router.post("/register", createUser);
  router.post("/verify-otp", verifyOTP);
  router.get("/verify-email", verifyEmail);

  // ✅ Get all users (requires authentication)
  router
    .route("/")
    .post(createUser)               // Not necessary to createUser twice, can remove if redundant
    .get(authenticate, getAllUsers);

  // Add to favourites
  router.post('/favourites/add', authenticate, addToFavourites);

  // Remove from favourites
  router.post('/favourites/remove', authenticate, removeFromFavourites);

  router.get('/favourites', authenticate, getFavourites);


  // ✅ User login and logout
  router.post("/auth", loginUser);
  router.post("/logout", logoutCurrentUser);

  export default router;
