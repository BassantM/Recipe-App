
  import 'package:noteit/features/home/api/products_model.dart';

sealed class ResponseState {}

  class InitResponse extends ResponseState {}


  class SuccessResponse extends ResponseState {
    final List<ProductsModel> products;
    SuccessResponse(this.products);
  }

  class LoadingResponse extends ResponseState {}

  class FailedResponse extends ResponseState {
    final String error;
    FailedResponse(this.error);
  }
