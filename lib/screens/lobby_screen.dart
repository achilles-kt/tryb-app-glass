import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart'; // Icons
import '../core/app_theme.dart';
import '../widgets/glass_card.dart';

class LobbyScreen extends StatelessWidget {
  const LobbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Content
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                _buildClubTitle(),
                Expanded(child: _buildTableList()),
              ],
            ),
          ),

          // 2. The Play Button (Floating at bottom)
          Positioned(
            bottom: 40,
            left: 0, 
            right: 0,
            child: Center(child: _buildPlayButton()),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Profile Info
          Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white24)
                ),
                child: const Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Alex", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Level 12", style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              )
            ],
          ),
          // Currency Pills
          GlassCard(
            height: 36,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(PhosphorIcons.coins(), color: Colors.yellow, size: 16),
                  const SizedBox(width: 8),
                  const Text("24k"),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildClubTitle() {
    return Column(
      children: [
        const Text("High Rollers", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            const Text("425 Online", style: TextStyle(color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildTableList() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        _tableItem("2P", "WIN 900 GOLD", "Entry: 500"),
        _tableItem("TEAM", "WIN 5K GOLD", "Entry: 2.5k"),
        _tableItem("2P", "WIN 100 GEMS", "Entry: 50 Gems"),
        const SizedBox(height: 100), // Space for play button
      ],
    );
  }

  Widget _tableItem(String badge, String winText, String entryText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        height: 120,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(border: Border.all(color: Colors.white), borderRadius: BorderRadius.circular(4)),
                    child: Text(badge, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                  Text(winText, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.neonBlue)),
                ],
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person, color: Colors.white54),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text("VS", style: TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white24)),
                  ),
                  Icon(Icons.add_circle_outline, color: Colors.white54),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(entryText, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const Text("Open", style: TextStyle(fontSize: 12, color: AppColors.neonGreen)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayButton() {
    return Container(
      width: 80, height: 80,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: AppColors.neonPurple.withOpacity(0.5), blurRadius: 20, spreadRadius: 2)
        ],
        border: Border.all(color: Colors.white30, width: 3)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.play_arrow, color: Colors.white, size: 30),
          Text("PLAY", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold))
        ],
      ),
    );
  }
}