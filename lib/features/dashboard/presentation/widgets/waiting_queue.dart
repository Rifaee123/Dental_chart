import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class WaitingQueue extends StatelessWidget {
  const WaitingQueue({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(context),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildQueueItem(
                  context,
                  "Michael Scott",
                  "15m",
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBvTwPlszxN_8KKEmnXzbp_ah_OnRXlGOBHq0m5-K4G7tY6fvrS-SlZBy-bptx1tWPen4CZYXO_YZOa30OuMT3dP-IR3hwhTFzRCN-d89GFBDv3vnitE9Qij2peIVHa19i75mAHnUsYgmrodlTcZ8n50Q8Lsw5bWSCd_tnGNIhP1j9Ps81j-ACE8CUrF3IcArFLsnMFM6zWWyZ3pf0A5gadi1B93CvK6dB2gXBovjfVLiCwIG063amZPXC9YOcS5pr1AfMvjXySg7DJ',
                ),
                const SizedBox(height: 12),
                _buildQueueItem(
                  context,
                  "Pam Beesly",
                  "5m",
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCCOdLGGvK2SNHiagUkNiPkFxWl7ASPOGE4z5MlfRJQPeeLQ7KUalWVDNagw9QxRlSDfbXOHzGPaQUqKZtETHBNc5WNeb0JaotAwkneTZt2FY16VPw_murk2_Zuqb3iiMF69Ajn-LyVsKzqQZqPzIWABtUfNIPG36Ak-qNRztg6hi6RX36bVqnow5qdQd0TsGt7vNN1fBT2f23NEUJd71Hlpc6gIE7WV098sJZX0geSdZY4Wy5C35sEHV7SQdcGJpRldK6eoGY4IPF3',
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "View full queue",
                    style: TextStyle(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Waiting Queue",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.textDark : AppColors.textLight,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "4 Waiting",
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQueueItem(
    BuildContext context,
    String name,
    String time,
    String imgUrl,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF2D3748).withOpacity(0.3)
            : const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 20, backgroundImage: NetworkImage(imgUrl)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
                Text(
                  "Waiting for $time",
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
              ],
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              color: AppColors.primary,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
