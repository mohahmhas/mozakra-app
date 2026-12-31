import 'package:e_store/core/di/get_it.dart';
import 'package:e_store/core/generated/app_assets.dart';
import 'package:e_store/core/router/routes.dart';
import 'package:e_store/core/shared/helpers/extensions.dart';
import 'package:e_store/core/translations/locale_keys.dart';
import 'package:e_store/features/auth/presentation/cubit/logout_bloc/logout_cubit.dart';
import 'package:e_store/features/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LogoutMenuTile extends StatelessWidget {
  const LogoutMenuTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LogoutCubit>(),
      child: BlocConsumer<LogoutCubit, LogoutState>(
        listener: (context, state) {
          if (state is LogoutSuccess) {
            context.go(Routes.login);
          }

          if (state is LogoutFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
          }
        },
        builder: (context, state) {
          return ProfileMenuTile(
            title: LocaleKeys.logOut.tr(),
            iconPath: context.isArabic
                ? AppAssets.svgLogoutIconEn
                : AppAssets.svgLogoutIconAr,
            isLogout: true,
            onTap: state is LogoutLoading
                ? null
                : () => context.read<LogoutCubit>().logout(),
          );
        },
      ),
    );
  }
}