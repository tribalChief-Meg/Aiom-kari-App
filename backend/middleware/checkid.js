import { isValidObjectId } from "mongoose";

const checkId = (req, res, next) => {
  const { id } = req.params;

  if (!isValidObjectId(id)) {
    return res.status(400).json({
      success: false,
      message: `Invalid ObjectId: ${id}`,
    });
  }

  next();
};

export default checkId;
