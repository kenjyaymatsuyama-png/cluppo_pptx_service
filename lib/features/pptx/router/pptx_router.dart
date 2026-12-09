import 'package:go_router/go_router.dart';

import '../layout/pptx_shell.dart';
import '../pages/document_create_page.dart';
import '../pages/document_list_page.dart';
import '../pages/template_register_page.dart';

GoRouter createPptxRouter() {
  return GoRouter(
    initialLocation: '/documents',
    routes: [
      GoRoute(
        path: '/',
        redirect: (_, _) => '/documents',
      ),
      ShellRoute(
        builder: (context, state, child) => PptxShell(
          currentPath: state.uri.path,
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/documents',
            builder: (context, state) => const DocumentListPage(),
          ),
          GoRoute(
            path: '/documents/new',
            builder: (context, state) => const DocumentCreatePage(),
          ),
          GoRoute(
            path: '/templates',
            builder: (context, state) => const TemplateRegisterPage(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => const PptxShell(
      currentPath: '/documents',
      child: DocumentListPage(),
    ),
  );
}
