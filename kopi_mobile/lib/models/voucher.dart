class Voucher {
  const Voucher({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.expiredAt,
    required this.minimumSpend,
  });

  final int id;
  final String title;
  final String subtitle;
  final String expiredAt;
  final String minimumSpend;

  factory Voucher.fromJson(Map<String, dynamic> json) {
    return Voucher(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '-',
      subtitle: json['subtitle'] as String? ?? '-',
      expiredAt: json['expired_at'] as String? ?? '-',
      minimumSpend: json['minimum_spend'] as String? ?? '-',
    );
  }
}
