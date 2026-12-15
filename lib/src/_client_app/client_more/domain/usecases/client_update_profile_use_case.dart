import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/core.dart';
import '../../../../common/domain/entity/users/client_entity.dart';
import '../repositories/client_more_repository.dart';

@Injectable()
class ClientUpdateProfileUseCase extends IUseCase<ClientEntity, ClientUpdateProfileParams> {
  final ClientMoreRepository _repository;

  ClientUpdateProfileUseCase(this._repository);
  @override
  Future<Either<Failure, ClientEntity>> call(ClientUpdateProfileParams params) async {
    return await _repository.updateClientData(params);
  }
}

class ClientUpdateProfileParams {
  final AttachmentEntity? image;
  final String name;

  const ClientUpdateProfileParams({required this.image, required this.name});

  Map<String, dynamic> get toMap {
    final MultipartFile? file = image?.path.toMultipartFile;
    return {if (file != null) 'avatar': file, 'name': name, "_method": "put"};
  }
}
