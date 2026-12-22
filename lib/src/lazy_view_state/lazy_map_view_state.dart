import 'package:custom_core_types/custom_core_types.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_wrapper/riverpod_wrapper.dart';

/// key を指定して遅延初期化を行う ViewModel の型
class LazyMapViewState<K, V> extends LazyMap<K, LazyViewState<V>> {
  LazyMapViewState({
    super.initialData,
    required super.onAnyAccess,
    required super.onNewAccess,
    required V Function(K key) placeholder,
  }) : super(
         placeholder: (K key) => LazyViewState.placeholder(placeholder(key)),
       );

  /// コピーメソッドのためのプライベートなコンストラクタ
  LazyMapViewState._copy({
    required Map<K, LazyViewState<V>> source,
    required super.onAnyAccess,
    required super.onNewAccess,
    required super.placeholder,
  }) : super(initialData: source);

  /// 受信データを当てはめたコピーを返す
  LazyMapViewState<K, V> copyReception(K key, V value) =>
      copyWith(key, LazyViewState.data(value));

  /// [copyWith] の override
  ///
  /// 呼び出しは、他のメソッドに限定する。
  @protected
  @override
  LazyMapViewState<K, V> copyWith(K key, LazyViewState<V> value) {
    final newMap = Map<K, LazyViewState<V>>.of(source)..[key] = value;
    return LazyMapViewState._copy(
      source: newMap,
      onAnyAccess: onAnyAccess,
      onNewAccess: onNewAccess,
      placeholder: placeholder,
    );
  }

  @override
  LazyMapViewState<K, V> copyAs(Map<K, LazyViewState<V>> newMap) {
    return LazyMapViewState._copy(
      source: newMap,
      onAnyAccess: onAnyAccess,
      onNewAccess: onNewAccess,
      placeholder: placeholder,
    );
  }
}

/// key を指定して遅延初期化を行う ViewModel の型
class AlterKeyLazyMapViewState<SrcK, OprK, V>
    extends AlterKeyLazyMap<SrcK, OprK, LazyViewState<V>> {
  AlterKeyLazyMapViewState({
    required SrcK Function(OprK) onOperated,
    super.initialData,
    required super.onAnyAccess,
    required super.onNewAccess,
    required V Function(OprK key) placeholder,
  }) : super(
         onOperated,
         placeholder: (OprK key) => LazyViewState.placeholder(placeholder(key)),
       );

  /// コピーメソッドのためのプライベートなコンストラクタ
  AlterKeyLazyMapViewState._copy({
    required SrcK Function(OprK) onOperated,
    required Map<SrcK, LazyViewState<V>> source,
    required super.onAnyAccess,
    required super.onNewAccess,
    required super.placeholder,
  }) : super(onOperated, initialData: source);

  /// 受信データを当てはめたコピーを返す
  AlterKeyLazyMapViewState<SrcK, OprK, V> copyReception(OprK key, V value) =>
      copyWith(key, LazyViewState.data(value));

  /// [copyWith] の override
  ///
  /// 呼び出しは、他のメソッドに限定する。
  @protected
  @override
  AlterKeyLazyMapViewState<SrcK, OprK, V> copyWith(
    OprK key,
    LazyViewState<V> value,
  ) {
    final newMap = Map<SrcK, LazyViewState<V>>.of(source)
      ..[onOperated(key)] = value;

    return AlterKeyLazyMapViewState._copy(
      onOperated: onOperated,
      source: newMap,
      onAnyAccess: onAnyAccess,
      onNewAccess: onNewAccess,
      placeholder: placeholder,
    );
  }

  @override
  AlterKeyLazyMapViewState<SrcK, OprK, V> copyAs(
    Map<SrcK, LazyViewState<V>> newMap,
  ) {
    return AlterKeyLazyMapViewState._copy(
      onOperated: onOperated,
      source: newMap,
      onAnyAccess: onAnyAccess,
      onNewAccess: onNewAccess,
      placeholder: placeholder,
    );
  }
}
