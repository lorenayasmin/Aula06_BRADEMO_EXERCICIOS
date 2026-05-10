Future<String> reportUserRole() async {
  final role = await fetchRole();
  return 'User role: $role';
}

Future<String> reportLogins() async {
  final logins = await fetchLoginAmount();
  return 'Total number of logins: $logins';
}

Future<String> fetchRole() =>
    Future.delayed(const Duration(milliseconds: 500), () => 'tester');

Future<int> fetchLoginAmount() =>
    Future.delayed(const Duration(milliseconds: 500), () => 57);

void main() async {
  print(await reportUserRole());
  print(await reportLogins());
}
