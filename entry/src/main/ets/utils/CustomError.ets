/**
 * 自定义错误类
 * 用于在应用中抛出和捕获错误
 */
export class CustomError extends Error {
  code: string;

  constructor(message: string, code: string = 'UNKNOWN_ERROR') {
    super(message);
    this.name = 'CustomError';
    this.code = code;
  }
}

/**
 * 服务未初始化错误
 */
export class ServiceNotInitializedError extends CustomError {
  constructor(serviceName: string) {
    super(`${serviceName} 未初始化`, 'SERVICE_NOT_INITIALIZED');
    this.name = 'ServiceNotInitializedError';
  }
}
