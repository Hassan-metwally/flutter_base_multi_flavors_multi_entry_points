part of 'representative_statistics_cubit.dart';

class RepresentativeStatisticsState extends Equatable {
  final Async<StatisticsEntity> getStatisticsState;
  const RepresentativeStatisticsState({required this.getStatisticsState});

  factory RepresentativeStatisticsState.initial() {
    return const RepresentativeStatisticsState(getStatisticsState: Async.initial());
  }

  RepresentativeStatisticsState copyWith({Async<StatisticsEntity>? getStatisticsState}) {
    return RepresentativeStatisticsState(getStatisticsState: getStatisticsState ?? this.getStatisticsState);
  }

  @override
  List<Object> get props => [getStatisticsState];
}
