class Optional<T> {
  final bool hasValue;
  final T? value;

  const Optional.absent() : hasValue = false, value = null;

  const Optional.present(this.value) : hasValue = true;

  static Optional<T> of<T>(T? value) => Optional.present(value);
}
