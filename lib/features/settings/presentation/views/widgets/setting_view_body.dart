import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/core/utils/colors.dart';
import 'package:market_hub/features/auth/data/data_source/local_user_data_source.dart';
import 'package:market_hub/features/settings/presentation/cubit/logout_cubit.dart';

class SettingViewBody extends StatefulWidget {

  final String? avatarUrl;

  const SettingViewBody({
    super.key,
    this.avatarUrl,
  });

  @override
  State<SettingViewBody> createState() => _SettingViewBodyState();
}

class _SettingViewBodyState extends State<SettingViewBody> {

  String name=myBox!.get("name");
  String email=myBox!.get("email");
  String address=myBox!.get("address");
  String phone=myBox!.get("phone");

  //String token=myBox!.get("token");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE259), // Light yellow
              Color(0xFFFFC107), // Amber/yellow premium
            ],
          ),
        ),
        child: SafeArea(
          child: FadeInUp(
            duration: const Duration(milliseconds: 600),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withValues(alpha: 0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ElasticIn(
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.amber.shade100,
                          backgroundImage: widget.avatarUrl != null ? NetworkImage(widget.avatarUrl!) : null,
                          child: widget.avatarUrl == null
                              ? Text(
                            name.isNotEmpty ? name[0].toUpperCase() : '?',
                            style: const TextStyle(fontSize: 40, color: Colors.amber),
                          )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        email,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 20),
                      Divider(color: Colors.grey[300]),
                      const SizedBox(height: 20),
                      _buildInfoRow(Icons.location_on, 'Address', address),
                      const SizedBox(height: 16),
                      _buildInfoRow(Icons.phone, 'Phone', phone),
                      const SizedBox(height: 30),
                      Spacer(),
                      BounceInUp(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.secondaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          ),
                          onPressed: () {

                            context.read<LogoutCubit>().logout(token: "token");
                          },
                          icon: const Icon(Icons.edit, color: Colors.white),
                          label:  Text(
                            'Logout',
                            style: TextStyle(
                                color: AppColors.whiteColor,
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.amber.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: Colors.amber[800]),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black87),
            ),
          ],
        ),
      ],
    );
  }
}