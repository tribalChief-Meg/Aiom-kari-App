// import express from "express";
// import Product from "../models/productModel.js";

// const router = express.Router();

// // ✅ Get all products
// router.get("/", async (req, res) => {
//   try {
//     const products = await Product.find().select("name images actualPrice discountPercentage detail countInStock");
//     res.json(products);
//   } catch (error) {
//     res.status(500).json({ message: "Error fetching products" });
//   }
// });

// export default router;


import express from "express";
import formidable from "express-formidable";
import Product from "../models/productModel.js"; // Ensure named import

// Controllers
import {
  addProduct,
  updateProductDetails,
  removeProduct,
  fetchProducts,
  fetchProductById,
  fetchAllProducts,
  addProductReview,
  fetchTopProducts,
  fetchNewProducts,
  filterProducts,
  searchFetchProducts,
} from "../controllers/productController.js";

// Middlewares
import { authenticate, authorizeAdmin, authorizeSeller } from "../middleware/authMiddleware.js";
import checkId from "../middleware/checkId.js";

const router = express.Router();

// ✅ Fetch All Products + Add Product (Authenticated Seller Only)
router.route("/")
  .get(fetchProducts) // Public route
  .post(authenticate, authorizeSeller, formidable(), addProduct); // Seller only

// ✅ Fetch All Products (Admin Access)
router.route("/allProducts").get(authenticate, authorizeAdmin, fetchAllProducts);

// ✅ Search Products (GET with Query Params)
router.get("/search", searchFetchProducts);

// ✅ Fetch Top & New Products
router.get("/top", fetchTopProducts);
router.get("/new", fetchNewProducts);

// ✅ Fetch & Manage a Single Product
router
  .route("/:id")
  .get(fetchProductById) // Public
  .put(authenticate, authorizeSeller, formidable(), updateProductDetails) // Seller Only
  .delete(authenticate, authorizeSeller, removeProduct); // Seller Only

// ✅ Add Product Review
router.route("/:id/reviews").post(authenticate, checkId, addProductReview);

// ✅ Filtered Products (POST for filtering logic)
router.route("/filtered-products").post(filterProducts);

// ✅ Fetch Products By Seller (User ID)
router.get("/user/:userId", authenticate, async (req, res) => {
  try {
    const products = await Product.find({ sellerId: req.params.userId });
    res.json(products);
  } catch (error) {
    res.status(500).json({ message: "Error fetching seller's products" });
  }
});

export default router;
