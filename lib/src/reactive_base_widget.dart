import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rxdart/rxdart.dart';

abstract class ReactiveBaseWidget<T> extends StatefulWidget {
  final Stream<T> stream;

  /// The data shown until [stream] emits. When it is null and [stream] is a
  /// [ValueStream] that already has a value, that value is shown instead, so
  /// the widget is built with real data on its first frame rather than with
  /// the placeholder.
  final T? initialData;

  const ReactiveBaseWidget(this.stream, this.initialData, {Key? key})
      : super(key: key);

  Widget build(BuildContext context, T data);

  Widget errorBuild(BuildContext context, Object error) {
    return Center(
      child: Text(error.toString()),
    );
  }

  Widget placeHolderBuild(BuildContext context) {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS)
      return Center(child: CupertinoActivityIndicator());
    return Center(child: CircularProgressIndicator());
  }

  @override
  _ReactiveBaseWidgetState<T> createState() => _ReactiveBaseWidgetState<T>();
}

class _ReactiveBaseWidgetState<T> extends State<ReactiveBaseWidget<T>> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<T>(
      initialData: widget.initialData ?? _currentValue(widget.stream),
      stream: widget.stream,
      builder: (BuildContext context, AsyncSnapshot<T> snapshot) {
        if (snapshot.hasError)
          return widget.errorBuild(context, snapshot.error!);
        if (snapshot.hasData) return widget.build(context, snapshot.data!);
        return widget.placeHolderBuild(context);
      },
    );
  }

  /// The current value of a [ValueStream], or null for any other stream or a
  /// [ValueStream] that has no value yet.
  T? _currentValue(Stream<T> stream) {
    if (stream is ValueStream<T> && stream.hasValue) return stream.value;
    return null;
  }
}
