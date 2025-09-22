// import express from 'express';
// import path from "path";
// //import mongoose from 'mongoose';
// import dotenv from 'dotenv';
// import cors from 'cors';
// import connectDB from './db.js'; // ✅ Import DB connection function


// import userRoutes from './routes/userRoutes.js';  // Ensure you add .js extension
// import productRoutes from "./routes/productRoutes.js";

// dotenv.config();
// connectDB(); // ✅ Call the function before starting the server


// const app = express();
// app.use(express.json());
// app.use(cors());

// // ✅ Serve Images from "uploads" (outside backend/)
// const __dirname = path.resolve();
// app.use("/uploads", express.static(path.join(__dirname, "/uploads")));

// // MongoDB Connection
// // mongoose.connect(process.env.MONGO_URI)
// //   .then(() => console.log('MongoDB connected'))
// //   .catch((err) => console.error('MongoDB connection error:', err));

// // Routes
// app.use('/api/users', userRoutes);
// app.use("/api/products", productRoutes);

// // Health Check Route
// app.get('/', (req, res) => {
//   res.send('API is running...');
// });

// // Server Listening
// const PORT = process.env.PORT || 5001;
// app.listen(PORT, () => {
//   console.log(`Server running on port ${PORT}`);
// });


import express from 'express';
import path from "path";
import { fileURLToPath } from "url"; // ✅ Correct __dirname for ES Modules
//import mongoose from 'mongoose';
import dotenv from 'dotenv';
import cors from 'cors';
import connectDB from './db.js'; // ✅ Import DB connection function

import userRoutes from './routes/userRoutes.js';  // Ensure you add .js extension
import productRoutes from "./routes/productRoutes.js";

dotenv.config();
connectDB(); // ✅ Call the function before starting the server

const app = express();
app.use(express.json());
app.use(cors());

// ✅ Correct way to get __dirname in ES Module
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// ✅ Serve Images from "uploads" (outside backend/)
app.use("/uploads", express.static(path.join(__dirname, "../uploads")));

// MongoDB Connection
// mongoose.connect(process.env.MONGO_URI)
//   .then(() => console.log('MongoDB connected'))
//   .catch((err) => console.error('MongoDB connection error:', err));

// Routes
app.use('/api/users', userRoutes);
app.use("/api/products", productRoutes);

// Health Check Route
app.get('/', (req, res) => {
  res.send('API is running...');
});

// Server Listening
const PORT = process.env.PORT || 5001;
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
