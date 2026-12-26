import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../generated/app_localizations.dart';
import '../../providers/book_catalog_provider.dart';
import '../../widgets/book_catalog_card.dart';
import 'book_details_page.dart';

class BookCatalogPage extends StatelessWidget {
  const BookCatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _BookCatalogView();
  }
}

class _BookCatalogView extends StatefulWidget {
  const _BookCatalogView();

  @override
  State<_BookCatalogView> createState() => _BookCatalogViewState();
}

class _BookCatalogViewState extends State<_BookCatalogView> {
  late final BookCatalogProvider _catalogProvider;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _catalogProvider = context.read<BookCatalogProvider>();
    _searchController = TextEditingController(
      text: _catalogProvider.searchQuery,
    );
  }

  @override
  void dispose() {
    _catalogProvider.clearSearchQuery(notify: false);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.watch<BookCatalogProvider>();
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        titleSpacing: 20,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.catalogTitle,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            Text(
              l10n.catalogSubtitle,
              style: TextStyle(
                fontSize: 12,
                color: colors.onSurface.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: TextField(
                controller: _searchController,
                onChanged: provider.setSearchQuery,
                decoration: InputDecoration(
                  hintText: l10n.catalogSearchHint,
                  prefixIcon: Icon(
                    Icons.search,
                    color: colors.onSurface.withValues(alpha: 0.65),
                  ),
                  filled: true,
                  fillColor: colors.surface,
                ),
              ),
            ),
            _CategoryChips(provider: provider, l10n: l10n),
            const SizedBox(height: 8),
            Expanded(
              child: _CatalogBody(provider: provider, l10n: l10n),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  const _CategoryChips({required this.provider, required this.l10n});

  final BookCatalogProvider provider;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final categories = provider.categories;

    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          _CategoryChip(
            label: l10n.catalogAll,
            selected: provider.selectedCategory.isEmpty,
            onTap: () => provider.selectCategory(''),
          ),
          for (final category in categories) ...[
            const SizedBox(width: 8),
            _CategoryChip(
              label: category,
              selected: provider.selectedCategory == category,
              onTap: () => provider.selectCategory(category),
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ActionChip(
      onPressed: onTap,
      label: Text(label),
      labelStyle: TextStyle(
        color: selected ? colors.onPrimary : colors.onSurface,
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
      backgroundColor: selected ? colors.primary : colors.surface,
      side: BorderSide(
        color: selected
            ? colors.primary
            : colors.onSurface.withValues(alpha: 0.18),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    );
  }
}

class _CatalogBody extends StatelessWidget {
  const _CatalogBody({required this.provider, required this.l10n});

  final BookCatalogProvider provider;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    switch (provider.status) {
      case BookCatalogStatus.loading:
        return Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.primary,
          ),
        );
      case BookCatalogStatus.error:
        return _CatalogMessage(
          icon: Icons.cloud_off_outlined,
          title: l10n.catalogLoadError,
          message: switch (provider.error) {
            BookCatalogError.apiNotConfigured => l10n.catalogApiNotConfigured,
            BookCatalogError.loadFailed => l10n.catalogLoadErrorMessage,
            null => l10n.catalogLoadErrorMessage,
          },
        );
      case BookCatalogStatus.initial:
      case BookCatalogStatus.empty:
        if (provider.filteredCatalog.isEmpty &&
            (provider.searchQuery.isNotEmpty ||
                provider.selectedCategory.isNotEmpty)) {
          return _CatalogMessage(
            icon: Icons.search_off,
            title: l10n.catalogNoResults,
            message: l10n.catalogNoResultsSubtitle,
          );
        }
        return _CatalogMessage(
          icon: Icons.menu_book_outlined,
          title: l10n.catalogEmpty,
          message: l10n.catalogEmptySubtitle,
        );
      case BookCatalogStatus.success:
        final books = provider.filteredCatalog;
        if (books.isEmpty) {
          return _CatalogMessage(
            icon: Icons.search_off,
            title: l10n.catalogNoResults,
            message: l10n.catalogNoResultsSubtitle,
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.56,
          ),
          itemCount: books.length,
          itemBuilder: (context, index) {
            final book = books[index];
            return BookCatalogCard(
              book: book,
              availableLabel: l10n.catalogAvailable,
              unavailableLabel: l10n.catalogUnavailable,
              onTap: () {
                Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => BookDetailsPage(book: book),
                  ),
                );
              },
            );
          },
        );
    }
  }
}

class _CatalogMessage extends StatelessWidget {
  const _CatalogMessage({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 58,
              color: colors.onSurface.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: colors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
