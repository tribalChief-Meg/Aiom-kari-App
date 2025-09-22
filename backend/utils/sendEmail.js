import nodemailer from 'nodemailer';

const sendEmail = async (recipientEmail, subject, message) => {
  try {
    // Create transporter configuration
    const transporter = nodemailer.createTransport({
      service: 'gmail',
      auth: {
        user: process.env.EMAIL_USER,
        pass: process.env.EMAIL_PASS,
      },
    });

    // Define email options
    const mailOptions = {
      from: `"Aiom-Kari Support" <${process.env.EMAIL_USER}>`,  // Custom sender name
      to: recipientEmail,
      subject,
      html: message,
    };

    // Send the email
    const info = await transporter.sendMail(mailOptions);
    console.log(`Email sent successfully to ${recipientEmail}: ${info.response}`);
  } catch (error) {
    console.error(`Error sending email to ${recipientEmail}:`, error);
    throw new Error('Email sending failed.');
  }
};

export default sendEmail;
