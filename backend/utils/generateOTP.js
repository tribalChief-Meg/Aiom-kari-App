import crypto from 'crypto';

const generateOTP = () => {
  return crypto.randomBytes(3).toString('hex'); // 6-character OTP (more secure)
};

export default generateOTP;
