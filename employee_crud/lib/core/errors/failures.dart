abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super('Something went wrong. Please try again.');
}

class ConflictFailure extends Failure {
  const ConflictFailure(super.message);
}
