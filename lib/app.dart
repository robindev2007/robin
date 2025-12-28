import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:robin/joke.dart';

class JokeView extends ConsumerWidget {
  const JokeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jokeState = ref.watch(randomJokeProvider);

    return Scaffold(
      body: SingleChildScrollView(
        child: Expanded(
          child: Container(
            // Subtle gradient background for a premium feel
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue.shade50, Colors.white],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 40.0,
              ),
              child: Column(
                children: [
                  // 1. Content Area with Animated Switcher for smooth transitions
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: jokeState.when(
                      skipLoadingOnRefresh: false,
                      loading: () =>
                          const _LoadingWidget(key: ValueKey('loading')),
                      error: (error, _) => _ErrorWidget(
                        key: const ValueKey('error'),
                        message: error.toString(),
                      ),
                      data: (joke) =>
                          _JokeDisplay(key: ValueKey(joke.id), joke: joke),
                    ),
                  ),

                  // 2. Beautiful Action Button
                  _CustomFetchButton(
                    isLoading: jokeState.isLoading,
                    onPressed: () => ref.invalidate(randomJokeProvider),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _JokeDisplay extends StatelessWidget {
  final Joke joke;
  const _JokeDisplay({super.key, required this.joke});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.format_quote_rounded, color: Colors.blue, size: 40),
          const SizedBox(height: 16),
          Text(
            joke.setup,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2D3142),
              height: 1.3,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(thickness: 1, color: Color(0xFFF1F4F8)),
          ),
          Text(
            joke.punchline,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.blue.shade700,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomFetchButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressed;

  const _CustomFetchButton({required this.isLoading, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 60,
        width: isLoading ? 60 : double.infinity,
        decoration: BoxDecoration(
          color: isLoading ? Colors.grey.shade300 : Colors.blue.shade600,
          borderRadius: BorderRadius.circular(isLoading ? 30 : 20),
          boxShadow: [
            if (!isLoading)
              BoxShadow(
                color: Colors.blue.withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                )
              : const Text(
                  "Get Another Joke",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }
}

// Keep _LoadingWidget and _ErrorWidget but style them similarly with blue accents.

class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // A modern, themed spinner
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 80,
                width: 80,
                child: CircularProgressIndicator(
                  strokeWidth: 6,

                  color: Colors.blue.shade600,
                  backgroundColor: Colors.blue.shade100,
                ),
              ),
              Icon(
                Icons.sentiment_very_satisfied,
                color: Colors.blue.shade600,
                size: 32,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            "Finding something funny...",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.blue.shade800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorWidget extends StatelessWidget {
  final String message;
  const _ErrorWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.red.shade100, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.shade100,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.cloud_off_rounded,
              color: Colors.redAccent,
              size: 40,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Connection Error",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFFD32F2F),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message.contains('DioException')
                ? "Please check your internet connection and try again."
                : message,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.red.shade700, height: 1.4),
          ),
        ],
      ),
    );
  }
}
