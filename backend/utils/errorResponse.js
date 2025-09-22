class ErrorResponse extends Error {
    constructor(message, statusCode) {
      super(message);
      this.statusCode = statusCode;
    }
  
    // Method to format error response
    toJSON() {
      return {
        success: false,
        message: this.message,
        statusCode: this.statusCode,
      };
    }
  }
  
  export default ErrorResponse;
  