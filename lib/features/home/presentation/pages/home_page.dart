import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../generated/app_localizations.dart';
import '../../../books/models/book_catalog_item.dart';
import '../../../books/presentation/pages/book_details_page.dart';
import '../../../books/presentation/pages/book_catalog_page.dart';
import '../../../books/providers/book_catalog_provider.dart';
import '../../../books/widgets/book_catalog_card.dart';
import '../../../profile/presentation/pages/profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeView();
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  void _openCatalog(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const BookCatalogPage()),
    );
  }

  void _openProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfilePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final catalogProvider = context.watch<BookCatalogProvider>();
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: colors.surface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: colors.onSurface.withValues(alpha: 0.16),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Image.asset(
                                'assets/images/library_logo_transparent.png',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  spacing: 6,
                                  children: [
                                    Text(
                                      l10n.homeBrand,
                                      style: TextStyle(
                                        fontSize: 16,
                                        height: 1.2,
                                        fontWeight: FontWeight.w700,
                                        color: colors.primary,
                                      ),
                                    ),
                                    Text(
                                      '•',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: colors.onSurface.withValues(
                                          alpha: 0.65,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      l10n.homeGreeting,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: colors.onSurface.withValues(
                                          alpha: 0.65,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  l10n.homeSubtitle,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: colors.onSurface.withValues(
                                      alpha: 0.65,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _openProfile(context),
                            tooltip: l10n.homeNavProfile,
                            style: IconButton.styleFrom(
                              backgroundColor: colors.surface,
                              foregroundColor: colors.primary,
                              side: BorderSide(
                                color: colors.onSurface.withValues(alpha: 0.16),
                              ),
                            ),
                            icon: const Icon(Icons.person_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                      child: InkWell(
                        onTap: () => _openCatalog(context),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          height: 54,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: colors.surface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: colors.onSurface.withValues(alpha: 0.16),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search,
                                color: colors.onSurface.withValues(alpha: 0.65),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l10n.homeSearchHint,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: colors.onSurface.withValues(
                                      alpha: 0.65,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: catalogProvider.status == BookCatalogStatus.success
                        ? _HomeSection(
                            title: l10n.homeFeatured,
                            action: l10n.homeViewAll,
                            onAction: () => _openCatalog(context),
                            child: _HomeBookList(
                              books: catalogProvider.featuredBooks,
                              l10n: l10n,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  if (catalogProvider.status != BookCatalogStatus.success)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _HomeCatalogState(
                        status: catalogProvider.status,
                        error: catalogProvider.error,
                        l10n: l10n,
                      ),
                    ),
                  if (catalogProvider.status == BookCatalogStatus.success)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                        child: Text(
                          l10n.homeCategories,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: colors.primary,
                          ),
                        ),
                      ),
                    ),
                  if (catalogProvider.status == BookCatalogStatus.success)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                        child: _HomeCategoryList(
                          categories: catalogProvider.categories,
                          onSelected: (category) {
                            catalogProvider.selectCategory(category);
                            _openCatalog(context);
                          },
                        ),
                      ),
                    ),
                  if (catalogProvider.status == BookCatalogStatus.success)
                    SliverToBoxAdapter(
                      child: _HomeSection(
                        title: l10n.homePopular,
                        action: l10n.homeMore,
                        onAction: () => _openCatalog(context),
                        child: _HomeBookList(
                          books: catalogProvider.popularBooks,
                          l10n: l10n,
                        ),
                      ),
                    ),
                  if (catalogProvider.status == BookCatalogStatus.success)
                    SliverToBoxAdapter(
                      child: _HomeSection(
                        title: l10n.homeMoreBooks,
                        action: l10n.homeViewAll,
                        onAction: () => _openCatalog(context),
                        child: _HomeBookList(
                          books: catalogProvider.curatedBooks,
                          l10n: l10n,
                        ),
                      ),
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            ),
            _BottomNavigation(
              onHome: () {},
              onCatalog: () => _openCatalog(context),
              onProfile: () => _openProfile(context),
              l10n: l10n,
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeCatalogState extends StatelessWidget {
  const _HomeCatalogState({
    required this.status,
    required this.error,
    required this.l10n,
  });

  final BookCatalogStatus status;
  final BookCatalogError? error;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    if (status == BookCatalogStatus.loading ||
        status == BookCatalogStatus.initial) {
      return Center(child: CircularProgressIndicator(color: colors.primary));
    }

    final isError = status == BookCatalogStatus.error;
    final message = switch (error) {
      BookCatalogError.apiNotConfigured => l10n.catalogApiNotConfigured,
      BookCatalogError.loadFailed => l10n.catalogLoadErrorMessage,
      null => l10n.catalogLoadErrorMessage,
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isError ? Icons.cloud_off_outlined : Icons.menu_book_outlined,
              size: 52,
              color: colors.onSurface.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 16),
            Text(
              isError ? l10n.catalogLoadError : l10n.catalogEmpty,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isError ? message : l10n.catalogEmptySubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeSection extends StatelessWidget {
  const _HomeSection({
    required this.title,
    required this.action,
    required this.onAction,
    required this.child,
  });

  final String title;
  final String action;
  final VoidCallback onAction;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
                TextButton(
                  onPressed: onAction,
                  child: Text(
                    action,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: colors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _HomeBookList extends StatelessWidget {
  const _HomeBookList({required this.books, required this.l10n});

  final List<BookCatalogItem> books;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    if (books.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          l10n.catalogEmpty,
          style: TextStyle(color: colors.onSurface.withValues(alpha: 0.65)),
        ),
      );
    }

    return SizedBox(
      height: 300,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: books.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final book = books[index];
          return SizedBox(
            width: 164,
            child: BookCatalogCard(
              book: book,
              availableLabel: l10n.catalogAvailable,
              unavailableLabel: l10n.catalogUnavailable,
              onTap: () => Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => BookDetailsPage(book: book),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HomeCategoryList extends StatelessWidget {
  const _HomeCategoryList({required this.categories, required this.onSelected});

  final List<String> categories;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    if (categories.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          return ActionChip(
            label: Text(category),
            onPressed: () => onSelected(category),
            backgroundColor: colors.surface,
            side: BorderSide(color: colors.onSurface.withValues(alpha: 0.16)),
            labelStyle: TextStyle(
              color: colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          );
        },
      ),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({
    required this.onHome,
    required this.onCatalog,
    required this.onProfile,
    required this.l10n,
  });

  final VoidCallback onHome;
  final VoidCallback onCatalog;
  final VoidCallback onProfile;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 68,
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(color: colors.onSurface.withValues(alpha: 0.16)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _NavItem(
              icon: Icons.home_rounded,
              label: l10n.homeNavHome,
              selected: true,
              onTap: onHome,
            ),
          ),
          Expanded(
            child: _NavItem(
              icon: Icons.menu_book_outlined,
              label: l10n.homeNavCatalog,
              onTap: onCatalog,
            ),
          ),
          Expanded(
            child: _NavItem(
              icon: Icons.person_outline,
              label: l10n.homeNavProfile,
              onTap: onProfile,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = selected
        ? colors.primary
        : colors.onSurface.withValues(alpha: 0.6);
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 23, color: color),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
