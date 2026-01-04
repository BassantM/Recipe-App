import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noteit/features/home/api/dio.dart';
import 'package:noteit/features/home/api/api_cubit/api_state.dart';
import 'package:noteit/features/home/api/products_model.dart';

class ResponseCubit extends Cubit<ResponseState> {
  ResponseCubit() : super(InitResponse());

  final ApiService api = ApiService();

  Future<void> getProducts() async{
    emit(LoadingResponse());
    try{
       List<ProductsModel> products = await api.fetchProduct();
      emit(SuccessResponse(products));
    }
    catch(e){
      emit(FailedResponse('error while fetching data $e'));
    }
  }
}
