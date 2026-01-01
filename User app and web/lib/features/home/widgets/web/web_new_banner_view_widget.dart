import 'package:carousel_slider/carousel_slider.dart';
import 'package:sixam_mart/common/widgets/hover/text_hover.dart';
import 'package:sixam_mart/features/banner/controllers/banner_controller.dart';
import 'package:sixam_mart/features/item/controllers/item_controller.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/item/domain/models/basic_campaign_model.dart';
import 'package:sixam_mart/features/item/domain/models/item_model.dart';
import 'package:sixam_mart/common/models/module_model.dart';
import 'package:sixam_mart/features/store/domain/models/store_model.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/store/screens/store_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:url_launcher/url_launcher_string.dart';

class WebNewBannerViewWidget extends StatefulWidget {
  final bool isFeatured;
  const WebNewBannerViewWidget({super.key, required this.isFeatured});

  @override
  State<WebNewBannerViewWidget> createState() => _WebNewBannerViewWidgetState();
}

class _WebNewBannerViewWidgetState extends State<WebNewBannerViewWidget> {
  final CarouselSliderController _carouselController = CarouselSliderController();


  @override
  Widget build(BuildContext context) {

    return GetBuilder<BannerController>(builder: (bannerController) {
      List<String?>? bannerList = widget.isFeatured ? bannerController.featuredBannerList : bannerController.bannerImageList;
      List<dynamic>? bannerDataList = widget.isFeatured ? bannerController.featuredBannerDataList : bannerController.bannerDataList;
      
      if (bannerList == null || bannerList.isEmpty) return const SizedBox();

      return SizedBox(
        width: MediaQuery.of(context).size.width,
        height: GetPlatform.isDesktop ? 800 : MediaQuery.of(context).size.width * 0.45,
        child: Stack(
          children: [
            CarouselSlider.builder(
              carouselController: _carouselController,
              options: CarouselOptions(
                autoPlay: true,
                enlargeCenterPage: false,
                disableCenter: true,
                viewportFraction: 1,
                autoPlayInterval: const Duration(seconds: 7),
                onPageChanged: (index, reason) {
                  bannerController.setCurrentIndex(index, true);
                },
                height: GetPlatform.isDesktop ? 800 : MediaQuery.of(context).size.width * 0.45,
              ),
              itemCount: bannerList.length,
              itemBuilder: (context, index, _) {
                return InkWell(
                  onTap: () async {
                    if(bannerDataList![index] is Item) {
                      Item? item = bannerDataList[index];
                      Get.find<ItemController>().navigateToItemPage(item, context);
                    }else if(bannerDataList[index] is Store) {
                      Store? store = bannerDataList[index];
                      if(widget.isFeatured && Get.find<SplashController>().moduleList != null) {
                        for(ModuleModel module in Get.find<SplashController>().moduleList!) {
                          if(module.id == store!.moduleId) {
                            Get.find<SplashController>().setModule(module);
                            break;
                          }
                        }
                      }
                      Get.toNamed(
                        RouteHelper.getStoreRoute(id: store!.id, page: widget.isFeatured ? 'module' : 'banner'),
                        arguments: StoreScreen(store: store, fromModule: widget.isFeatured),
                      );
                    }else if(bannerDataList[index] is BasicCampaignModel) {
                      BasicCampaignModel campaign = bannerDataList[index];
                      Get.toNamed(RouteHelper.getBasicCampaignRoute(campaign));
                    }else {
                      String url = bannerDataList[index];
                      if (await canLaunchUrlString(url)) {
                        await launchUrlString(url, mode: LaunchMode.externalApplication);
                      }else {
                        showCustomSnackBar('unable_to_found_url'.tr);
                      }
                    }
                  },
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: CustomImage(
                      image: '${bannerList[index]}',
                      fit: BoxFit.cover,
                      width: MediaQuery.of(context).size.width,
                    ),
                  ),
                );
              },
            ),
            

            

          ],
        ),
      );
    });
  }
}