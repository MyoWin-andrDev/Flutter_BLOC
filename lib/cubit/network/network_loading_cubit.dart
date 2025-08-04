import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'network_loading_state.dart';

class NetworkLoadingCubit extends Cubit<NetworkLoadingState> {
  NetworkLoadingCubit() : super(NetworkLoadingInitial());

  void networkLoading(){
    emit(NetworkLoadingInitial());
  }

  void success(){
    List<String> dataList = [];
    for(int i = 0; i < 10 ; i++){
        dataList.add("Value is $i");
    }
    emit(NetworkSuccess(dataList));
  }

  void failure(){
    emit(NetworkFailure("Error"));
  }
}
