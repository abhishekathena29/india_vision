/// A small wrapper describing the lifecycle of any async section of UI.
///
/// Every provider exposes its data as a [ViewState] so widgets can render
/// loading / empty / error states uniformly via `StateViews`.
sealed class ViewState<T> {
  const ViewState();

  R when<R>({
    required R Function() idle,
    required R Function() loading,
    required R Function(T value) data,
    required R Function() empty,
    required R Function(String message) error,
  }) {
    return switch (this) {
      Idle<T>() => idle(),
      Loading<T>() => loading(),
      Data<T>(:final value) => data(value),
      Empty<T>() => empty(),
      Failure<T>(:final message) => error(message),
    };
  }

  T? get valueOrNull => this is Data<T> ? (this as Data<T>).value : null;
  bool get isLoading => this is Loading<T>;
}

class Idle<T> extends ViewState<T> {
  const Idle();
}

class Loading<T> extends ViewState<T> {
  const Loading();
}

class Data<T> extends ViewState<T> {
  final T value;
  const Data(this.value);
}

class Empty<T> extends ViewState<T> {
  const Empty();
}

class Failure<T> extends ViewState<T> {
  final String message;
  const Failure(this.message);
}
