import 'package:flutter/material.dart';
import 'package:ecoscan_rewards/core/animations/fade_slide_animation.dart';
import 'package:ecoscan_rewards/core/animations/scale_tap_animation.dart';

class AnimationsDemoScreen extends StatelessWidget {
  const AnimationsDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo de animaciones')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FadeSlideAnimation(
              child: const Text(
                'Bienvenido a la pantalla de prueba',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 16),

            FadeSlideAnimation(
              delay: const Duration(milliseconds: 150),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Esta tarjeta aparece con animación suave'),
                ),
              ),
            ),

            const SizedBox(height: 16),

            ScaleTapAnimation(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Animación funcionando')),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Presióname',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
