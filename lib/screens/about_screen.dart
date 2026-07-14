import 'package:flutter/material.dart';
import 'package:jasmine/configs/versions.dart';

import 'components/right_click_pop.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return rightClickPop(child: _buildScreen(context), context: context);
  }

  Widget _buildScreen(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("关于"),
      ),
      body: ListView(
        children: [
          const Divider(),
          _buildLogo(),
          const Divider(),
          _buildInfo("当前版本", currentVersion()),
          const Divider(),
          _buildInfo("自动更新", "已移除"),
          const Divider(),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        double? width, height;
        if (constraints.maxWidth < constraints.maxHeight) {
          width = constraints.maxWidth / 3;
        } else {
          height = constraints.maxHeight / 3;
        }
        final l = width ?? height!;
        return Column(
          children: [
            Container(height: l / 4),
            SizedBox(
              width: l,
              height: l,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Opacity(
                  opacity: 0.9,
                  child: Icon(Icons.abc, size: l),
                ),
              ),
            ),
            Container(height: l / 4),
          ],
        );
      },
    );
  }

  Widget _buildInfo(String title, String value) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Text("$title : $value"),
    );
  }
}
