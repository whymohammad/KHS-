// Minimal backend stub to replace Firebase APIs for local/offline builds.
// Provides lightweight, no-op implementations matching the Firebase API used
// across the app so other files require minimal changes.

class User {
  final String uid;
  final String? displayName;
  User({required this.uid, this.displayName});
}

class FirebaseAuth {
  FirebaseAuth._() {
    currentUser = User(uid: 'local_user', displayName: 'Local User');
  }
  static final FirebaseAuth instance = FirebaseAuth._();
  User? currentUser;

  Future<void> signOut() async {}
  Future<void> sendPasswordResetEmail({required String email}) async {}
}

class FirebaseFirestore {
  FirebaseFirestore._();
  static final FirebaseFirestore instance = FirebaseFirestore._();

  CollectionReference<T> collection<T>(String path) => CollectionReference<T>(path);

  Future<T?> runTransaction<T>(Future<T> Function(Transaction tx) handler) async {
    final tx = Transaction();
    return handler(tx);
  }
}

class CollectionReference<T> {
  final String path;
  CollectionReference(this.path);

  Future<QuerySnapshot<T>> get() async => QuerySnapshot<T>([]);

  Stream<QuerySnapshot<T>> snapshots() => Stream<QuerySnapshot<T>>.empty();

  DocumentReference<T> doc([String? id]) => DocumentReference<T>(id ?? '');
}

class DocumentSnapshot<T> {
  final T _data;
  final String id;
  final bool exists;
  DocumentSnapshot(this._data, {this.id = '', this.exists = false});
  T data() => _data;
}

class QueryDocumentSnapshot<T> extends DocumentSnapshot<T> {
  QueryDocumentSnapshot(T data, {String id = ''}) : super(data, id: id, exists: true);
}

class QuerySnapshot<T> {
  final List<QueryDocumentSnapshot<T>> docs;
  QuerySnapshot(this.docs);
}

class DocumentReference<T> {
  final String path;
  DocumentReference(this.path);

  Future<DocumentSnapshot<T>> get() async => DocumentSnapshot<T>(null as T, id: path, exists: false);

  Future<void> set(T data) async {}

  Future<void> update(Map<String, dynamic> data) async {}
}

class Transaction {
  Future<DocumentSnapshot<T>> get<T>(DocumentReference<T> ref) async => ref.get();
  Future<void> update<T>(DocumentReference<T> ref, Map<String, dynamic> data) async => ref.update(data);
  Future<void> set<T>(DocumentReference<T> ref, T data) async => ref.set(data);
}

class FieldValue {
  // Return the list directly; update/set in stub are no-ops so this is sufficient.
  static dynamic arrayUnion(List items) => items;
  static dynamic arrayRemove(List items) => items;
}
