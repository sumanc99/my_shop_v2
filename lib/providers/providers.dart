// import 'package:flutter/material.dart';
import 'package:my_shop_v2/data/db/isar_service.dart';
import 'package:my_shop_v2/data/repositories/shop_user_repo.dart';
import 'package:my_shop_v2/view_models/shop_user_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> providers(IsarService isarService){
  return [

        Provider<IsarService>.value(value: isarService),

        // Shop user providers deals with user and shopdetails collection
        // repositories
        ProxyProvider<IsarService, ShopUserRepository>(

          update: (_,isarService,_) => ShopUserRepository(isar: isarService.isar),
        ),
        // viewModel
        ChangeNotifierProxyProvider<ShopUserRepository, ShopUserViewmodel>(
          create: (_)=>ShopUserViewmodel(repo: ShopUserRepository(isar: isarService.isar)), 
          update: (_,repo,_)=>ShopUserViewmodel(repo: repo)
        ),
        
       
  ];
}

// ChangeNotifierProxyProvider<StudentRepository, RollcallViewModel>(
//   create: (_) => RollcallViewModel(),
//   update: (_, repo, vm) => vm!..updateRepo(repo),
// ),