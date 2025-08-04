part of 'network_loading_cubit.dart';

@immutable
sealed class NetworkLoadingState {}

final class NetworkLoadingInitial extends NetworkLoadingState {}

class NetworkSuccess extends NetworkLoadingState{
  late final List<String> dataList;
  NetworkSuccess(this.dataList);
}

class NetworkFailure extends NetworkLoadingState{
  late final String error;
  NetworkFailure(this.error);
}