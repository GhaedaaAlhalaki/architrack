import 'package:architrack/controller/auth_controller.dart';
import 'package:architrack/view/sign_in.dart';
import 'package:architrack/view/sign_up.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class AuthView extends StatelessWidget {
  final controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/logo.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 200),
              child: Obx(() => TabBar(
                    controller: controller.tabController,
                    indicator: BoxDecoration(
                      color: Colors.white,
                      borderRadius: controller.selectedTabIndex.value == 0
                          ? const BorderRadius.only(topRight: Radius.circular(20))
                          : const BorderRadius.only(topLeft: Radius.circular(20)),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.amberAccent,
                    unselectedLabelColor: Colors.grey,
                    tabs: const [
                      Tab(text: 'SIGN UP'),
                      Tab(text: 'SIGN IN'),
                    ],
                  )),
            ),
            Expanded(
              child: TabBarView(
                controller: controller.tabController,
                children: const [
                  
                  SignUpPage(),
                  SignInPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
