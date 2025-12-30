import 'package:sixam_mart/features/banner/controllers/banner_controller.dart';
import 'package:sixam_mart/features/home/widgets/all_store_filter_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_brands_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_promo_video_view.dart';
import 'package:sixam_mart/features/home/widgets/web/web_highlight_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_top_offers_near_me.dart';
import 'package:sixam_mart/features/item/controllers/campaign_controller.dart';
import 'package:sixam_mart/features/category/controllers/category_controller.dart';
import 'package:sixam_mart/features/flash_sale/controllers/flash_sale_controller.dart';
import 'package:sixam_mart/features/location/controllers/location_controller.dart';
import 'package:sixam_mart/features/store/controllers/store_controller.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/home/widgets/web/middle_section_multiple_banner_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/module_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_basic_medicine_nearby_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_best_review_item_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_best_store_nearby_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_category_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_common_condition_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_coupon_banner_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_featured_categories_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_flash_sale_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_item_that_you_love_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_just_for_you_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_most_popular_item_banner_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_most_popular_item_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_new_banner_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_new_on_mart_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_new_on_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_populer_store_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_promotional_banner_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_recomanded_store_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_special_offer_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/web/web_visit_again_view_widget.dart';
import 'package:sixam_mart/helper/auth_helper.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/common/widgets/footer_view.dart';
import 'package:sixam_mart/common/widgets/item_view.dart';
import 'package:sixam_mart/common/widgets/paginated_list_view.dart';
import 'package:sixam_mart/features/dashboard/widgets/address_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/web_menu_bar.dart';


class WebNewHomeScreen extends StatefulWidget {
  final ScrollController scrollController;
  const WebNewHomeScreen({super.key, required this.scrollController});

  @override
  State<WebNewHomeScreen> createState() => _WebNewHomeScreenState();
}

class _WebNewHomeScreenState extends State<WebNewHomeScreen> {

  late bool _isLogin;
  bool active = false;

  @override
  void initState() {
    super.initState();
    _isLogin = AuthHelper.isLoggedIn();
    Get.find<SplashController>().getWebSuggestedLocationStatus();

    if(_isLogin){
      suggestAddressBottomSheet();
    }

  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> suggestAddressBottomSheet() async {
    active = await Get.find<LocationController>().checkLocationActive();
    if(!Get.find<SplashController>().webSuggestedLocation && active){
      Future.delayed(const Duration(seconds: 1), () {
        Get.dialog( const Center(child: SizedBox(height: 470, width: 550, child: AddressBottomSheetWidget(fromDialog: true))));
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    bool isPharmacy = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.pharmacy;
    bool isFood = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.food;
    bool isShop = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.ecommerce;
    Get.find<BannerController>().setCurrentIndex(0, false);
    bool isLoggedIn = AuthHelper.isLoggedIn();

    return Stack(clipBehavior: Clip.none, children: [

      // Main scrollable content with padding for fixed menu bar
      Padding(
        padding: const EdgeInsets.only(top: 100), // Space for fixed menu bar
        child: CustomScrollView(
          controller: widget.scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
                child: Column(children: [
  
                  Row(crossAxisAlignment : CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                    const SizedBox(width: Dimensions.paddingSizeDefault),
                    
                    Expanded(
                      flex: 2,
                      child: GetBuilder<BannerController>(builder: (bannerController) {
                        return bannerController.bannerImageList == null ?  const WebNewBannerViewWidget(isFeatured: false)
                            : bannerController.bannerImageList!.isEmpty ? const SizedBox() : const WebNewBannerViewWidget(isFeatured: false);
                      }),
                    ),
                    
                    const SizedBox(width: Dimensions.paddingSizeDefault),
  
                    GetBuilder<StoreController>(builder: (storeController) {
                      return GetBuilder<FlashSaleController>(builder: (flashController) {
                        bool isFlashSaleActive = (flashController.flashSaleModel?.activeProducts != null && flashController.flashSaleModel!.activeProducts!.isNotEmpty);
                        return Expanded(
                          flex: 1,
                          child: isFlashSaleActive ? const WebFlashSaleViewWidget() : const WebPromoVideoView(),
                        );
                      });
                    }),
                    
                    const SizedBox(width: Dimensions.paddingSizeDefault),
                  ]),
  
                  const SizedBox(height: Dimensions.paddingSizeLarge),
  
                  GetBuilder<CategoryController>(builder: (categoryController) {
                    return categoryController.categoryList == null ? WebCategoryViewWidget(categoryController: categoryController)
                        : categoryController.categoryList!.isEmpty ? const SizedBox() : WebCategoryViewWidget(categoryController: categoryController);
                  }),
  
                  _isLogin ?  WebVisitAgainView(fromFood: isFood) : const SizedBox(),
  
                  isPharmacy ? const WebBasicMedicineNearbyViewWidget()
                      : isShop ? const WebMostPopularItemViewWidget(isShop: true, isFood: false)
                      : const WebSpecialOfferView(isFood: false, isShop: false),
  
                  const WebHighlightWidget(),
  
                  (isPharmacy || isShop) ? const MiddleSectionMultipleBannerViewWidget()
                      : isFood ? const WebBestReviewItemViewWidget()
                      : const WebBestStoreNearbyViewWidget(),
  
                  isPharmacy ? const WebBestStoreNearbyViewWidget()
                      : isFood ? const WebNewOnViewWidget(isFood: true)
                      : isShop ? const WebPopularStoresView()
                      : const WebMostPopularItemViewWidget(isFood: false, isShop: false),
  
                  isShop ? const WebBrandsViewWidget() : (isPharmacy || isFood) ? const SizedBox() : const SizedBox(),
  
                  isPharmacy ? const WebJustForYouViewWidget()
                      : isFood ? const WebItemThatYouLoveViewWidget()
                      : isShop ? const WebSpecialOfferView(isFood: false, isShop: true)
                      : GetBuilder<CampaignController>(builder: (campaignController) {
                        return campaignController.basicCampaignList == null ?  WebMostPopularItemBannerViewWidget(campaignController: campaignController)
                        : campaignController.basicCampaignList!.isEmpty ? const SizedBox()
                        : WebMostPopularItemBannerViewWidget(campaignController: campaignController);
                  }),
  
                  isPharmacy ? const WebNewOnViewWidget()
                      : isFood ? const WebMostPopularItemViewWidget(isFood: true, isShop: false)
                      : isShop ? const WebBestReviewItemViewWidget()
                      : const WebBestReviewItemViewWidget(),
  
                  isPharmacy ? const WebCommonConditionViewWidget()
                      : isFood ? const WebJustForYouViewWidget()
                      : isShop ? const WebJustForYouViewWidget()
                      : const SizedBox(),
  
                  WebTopOffersNearMe(isFood: isFood, isPharmacy: isPharmacy, isShop: isShop),
  
                  isPharmacy ? const SizedBox()
                      : isFood ? const WebNewOnMartViewWidget()
                      : isShop ? const WebFeaturedCategoriesViewWidget()
                      : const WebJustForYouViewWidget(),
  
                  (isPharmacy || isFood) ? const SizedBox() : isShop ? const SizedBox() : const WebItemThatYouLoveViewWidget(),
  
                  (isPharmacy || isFood) ? const SizedBox() : isShop ? const SizedBox() : const SizedBox(), // WebItemThatYouLoveForShop and Coupon were already unboxed in previous steps
  
                  (isPharmacy || isFood) ? const SizedBox() : isShop ? const WebNewOnViewWidget() : const WebNewOnMartViewWidget(),
  
                  isFood ? const SizedBox() : const WebPromotionalBannerView(),
  
                ]),
              ),
  
            SliverPersistentHeader(
              pinned: true,
              delegate: SliverDelegate(
                height: 85,
                child: const AllStoreFilterWidget(),
              ),
            ),
  
            SliverToBoxAdapter(
              child: GetBuilder<StoreController>(builder: (storeController) {
                return FooterView(
                  child: SizedBox(
                    width: Dimensions.webMaxWidth,
                    child: PaginatedListView(
                      scrollController: widget.scrollController,
                      totalSize: storeController.storeModel?.totalSize,
                      offset: storeController.storeModel?.offset,
                      onPaginate: (int? offset) async => await storeController.getStoreList(offset!, false),
                      itemView: ItemsView(
                        isStore: true, items: null,
                        stores: storeController.storeModel?.stores,
                        padding: EdgeInsets.symmetric(
                          horizontal: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeExtraSmall : Dimensions.paddingSizeSmall,
                          vertical: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeExtraSmall : 0,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
  
          ],
        ),
      ),

      // Fixed Navigation Bar at top (Amazon-style)
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        child: const WebMenuBar(),
      ),

      const Positioned(right: 0, top: 0, bottom: 0, child: Center(child: ModuleWidget())),

    ]);
  }
}

class SliverDelegate extends SliverPersistentHeaderDelegate {
  Widget child;
  double height;

  SliverDelegate({required this.child, this.height = 50});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(SliverDelegate oldDelegate) {
    return oldDelegate.maxExtent != height || oldDelegate.minExtent != height || child != oldDelegate.child;
  }
}
