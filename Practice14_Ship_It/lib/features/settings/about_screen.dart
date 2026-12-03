import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../core/env.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const mode = kReleaseMode
        ? 'release'
        : kProfileMode
            ? 'profile'
            : 'debug';

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: FutureBuilder<PackageInfo>(
        future: PackageInfo.fromPlatform(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Unable to load app information'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final info = snapshot.data!;
          return ListView(
            children: [
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Version'),
                subtitle: Text('${info.version} (${info.buildNumber})'),
              ),
              const ListTile(
                leading: Icon(Icons.build),
                title: Text('Build mode'),
                subtitle: Text(mode),
              ),
              const ListTile(
                leading: Icon(Icons.public),
                title: Text('Environment'),
                subtitle: Text(Env.name),
              ),
              const ListTile(
                leading: Icon(Icons.dns),
                title: Text('API host'),
                subtitle: Text(Env.host),
              ),
              ListTile(
                leading: const Icon(Icons.description),
                title: const Text('Licenses'),
                onTap: () => showLicensePage(context: context),
              ),
            ],
          );
        },
      ),
    );
  }
}
