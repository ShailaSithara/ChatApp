import 'package:chat_app/src/data/datasources/firestore_msg_datasource.dart';
import 'package:chat_app/src/data/repositories.dart/chat_repo_impl.dart';
import 'package:chat_app/src/domain/usecases/get_message_usecase.dart';
import 'package:chat_app/src/domain/usecases/send_message_usecases.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../pages/sign_in_page.dart';
import '../pages/chat_list_page.dart';
import '../../domain/repositories/chat_repository.dart';

// Providers
final firestoreMessageDSProvider = Provider((ref) => FirestoreMessageDataSource());

final chatRepoProvider = Provider<ChatRepository>(
  (ref) => ChatRepositoryImpl(ref.watch(firestoreMessageDSProvider)),
);

final getMessagesUseCaseProvider = Provider(
  (ref) => GetMessagesUseCase(ref.watch(chatRepoProvider)),
);

final sendMessageUseCaseProvider = Provider(
  (ref) => SendMessageUseCase(ref.watch(chatRepoProvider)),
);

class RootRouter extends ConsumerWidget {
  const RootRouter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (!snap.hasData) return const SignInPage();
        return const ChatListPage();
      },
    );
  }
}