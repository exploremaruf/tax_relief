```
tax_relief/
│
├── assets/
│   ├── icons/
│   │   ├── ic_home.svg
│   │   ├── ic_chat.svg
│   │   ├── ic_documents.svg
│   │   ├── ic_fax.svg
│   │   ├── ic_profile.svg
│   │   ├── ic_notification.svg
│   │   └── ic_crown.svg                  # subscription/premium
│   │
│   ├── images/
│   │   ├── logo.png
│   │   ├── onboarding_bg.png
│   │   ├── onboarding_welcome.png
│   │   ├── sky_background.png            # সব screen এর cloud background
│   │   ├── subscription_bg.png
│   │   └── irs_logo.png
│   │
│   ├── fonts/
│   │   ├── Manrope-Regular.ttf
│   │   ├── Manrope-SemiBold.ttf
│   │   ├── Manrope-Bold.ttf
│   │   └── PlayfairDisplay-Italic.ttf    # onboarding headline
│   │
│   └── translations/
│       ├── en-US.json
│       └── bn-BD.json
│
├── lib/
│   │
│   ├── core/
│   │   ├── constants/
│   │   │   ├── api_endpoints.dart
│   │   │   ├── app_colors.dart
│   │   │   ├── app_strings.dart
│   │   │   ├── icon_strings.dart
│   │   │   └── image_strings.dart
│   │   │
│   │   ├── network/
│   │   │   ├── api_client.dart
│   │   │   └── error_handler.dart
│   │   │
│   │   ├── services/
│   │   │   ├── local_storage_service.dart
│   │   │   ├── firebase_service.dart
│   │   │   ├── notification_service.dart
│   │   │   ├── file_picker_service.dart      # document upload
│   │   │   ├── speech_service.dart           # AI chat voice input
│   │   │   ├── location_service.dart         # nearby IRS offices map
│   │   │   └── payment_service.dart          # in-app purchase / Stripe
│   │   │
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   │
│   │   └── utils/
│   │       ├── validators.dart
│   │       ├── date_formatter.dart
│   │       └── file_helper.dart
│   │
│   ├── features/
│   │   │
│   │   ├── onboarding/
│   │   │   ├── bindings/onboarding_binding.dart
│   │   │   ├── controllers/onboarding_controller.dart
│   │   │   └── views/
│   │   │       ├── splash_screen.dart
│   │   │       └── onboarding_screen.dart
│   │   │
│   │   ├── authentication/
│   │   │   ├── bindings/auth_binding.dart
│   │   │   ├── controllers/
│   │   │   │   ├── auth_controller.dart
│   │   │   │   └── forgot_password_controller.dart
│   │   │   ├── models/user_model.dart
│   │   │   ├── providers/auth_provider.dart
│   │   │   └── views/
│   │   │       ├── login_screen.dart
│   │   │       ├── register_screen.dart
│   │   │       ├── verify_email_screen.dart
│   │   │       ├── forgot_password_screen.dart
│   │   │       ├── enter_code_screen.dart
│   │   │       ├── reset_password_screen.dart
│   │   │       └── widgets/
│   │   │           ├── otp_input_field.dart
│   │   │           └── password_changed_dialog.dart
│   │   │
│   │   ├── home/
│   │   │   ├── bindings/home_binding.dart
│   │   │   ├── controllers/
│   │   │   │   ├── home_controller.dart
│   │   │   │   └── notification_controller.dart
│   │   │   ├── models/
│   │   │   │   ├── notification_model.dart
│   │   │   │   └── recent_activity_model.dart
│   │   │   ├── providers/home_provider.dart
│   │   │   └── views/
│   │   │       ├── main_navigation_screen.dart   # bottom nav bar
│   │   │       ├── home_screen.dart
│   │   │       ├── notification_screen.dart
│   │   │       ├── notification_empty_screen.dart
│   │   │       ├── notification_settings_screen.dart
│   │   │       ├── offline_screen.dart
│   │   │       └── widgets/
│   │   │           ├── ask_question_card.dart
│   │   │           ├── quick_action_tile.dart
│   │   │           └── notification_tile.dart
│   │   │
│   │   ├── ai_chat/
│   │   │   ├── bindings/chat_binding.dart
│   │   │   ├── controllers/
│   │   │   │   ├── chat_controller.dart
│   │   │   │   └── voice_chat_controller.dart
│   │   │   ├── models/
│   │   │   │   ├── chat_message_model.dart
│   │   │   │   └── chat_history_model.dart
│   │   │   ├── providers/chat_provider.dart
│   │   │   └── views/
│   │   │       ├── chat_intro_screen.dart
│   │   │       ├── chat_screen.dart
│   │   │       ├── chat_history_screen.dart
│   │   │       ├── voice_input_screen.dart
│   │   │       ├── no_credits_screen.dart
│   │   │       └── widgets/
│   │   │           ├── message_bubble.dart
│   │   │           ├── chat_input_bar.dart
│   │   │           ├── suggestion_chip.dart
│   │   │           ├── typing_indicator.dart
│   │   │           ├── out_of_credits_dialog.dart
│   │   │           └── delete_chat_dialog.dart
│   │   │
│   │   ├── subscription/
│   │   │   ├── bindings/subscription_binding.dart
│   │   │   ├── controllers/subscription_controller.dart
│   │   │   ├── models/
│   │   │   │   ├── plan_model.dart
│   │   │   │   └── billing_model.dart
│   │   │   ├── providers/subscription_provider.dart
│   │   │   └── views/
│   │   │       ├── choose_subscription_screen.dart
│   │   │       ├── premium_features_screen.dart
│   │   │       ├── payment_screen.dart
│   │   │       ├── free_trial_screen.dart
│   │   │       ├── subscription_success_screen.dart
│   │   │       └── widgets/
│   │   │           ├── plan_card.dart
│   │   │           └── feature_list_tile.dart
│   │   │
│   │   ├── tax_services/
│   │   │   ├── bindings/tax_services_binding.dart
│   │   │   ├── controllers/
│   │   │   │   ├── tax_services_controller.dart
│   │   │   │   ├── irs_office_controller.dart
│   │   │   │   └── irs_account_controller.dart
│   │   │   ├── models/
│   │   │   │   ├── tax_service_model.dart
│   │   │   │   ├── irs_office_model.dart
│   │   │   │   └── state_agency_model.dart
│   │   │   ├── providers/tax_services_provider.dart
│   │   │   └── views/
│   │   │       ├── tax_services_screen.dart
│   │   │       ├── irs_service_detail_screen.dart
│   │   │       ├── nearby_irs_offices_screen.dart   # map
│   │   │       ├── office_detail_screen.dart
│   │   │       ├── state_agency_screen.dart
│   │   │       ├── irs_account_screen.dart
│   │   │       ├── irs_id_me_screen.dart
│   │   │       └── widgets/
│   │   │           ├── service_card.dart
│   │   │           ├── office_list_tile.dart
│   │   │           └── leave_app_dialog.dart
│   │   │
│   │   ├── documents/
│   │   │   ├── bindings/documents_binding.dart
│   │   │   ├── controllers/
│   │   │   │   ├── documents_controller.dart
│   │   │   │   ├── upload_controller.dart
│   │   │   │   └── irs_form_controller.dart
│   │   │   ├── models/
│   │   │   │   ├── document_model.dart
│   │   │   │   └── irs_form_model.dart
│   │   │   ├── providers/documents_provider.dart
│   │   │   └── views/
│   │   │       ├── documents_screen.dart
│   │   │       ├── documents_empty_screen.dart
│   │   │       ├── upload_document_screen.dart
│   │   │       ├── document_detail_screen.dart
│   │   │       ├── irs_forms_list_screen.dart
│   │   │       ├── form_fill_screen.dart
│   │   │       ├── form_preview_screen.dart
│   │   │       ├── signature_screen.dart
│   │   │       ├── ai_form_help_screen.dart
│   │   │       └── widgets/
│   │   │           ├── document_tile.dart
│   │   │           ├── upload_progress_card.dart
│   │   │           ├── upload_success_dialog.dart
│   │   │           ├── delete_document_dialog.dart
│   │   │           ├── form_field_tile.dart
│   │   │           └── signature_pad.dart
│   │   │
│   │   ├── fax/
│   │   │   ├── bindings/fax_binding.dart
│   │   │   ├── controllers/fax_controller.dart
│   │   │   ├── models/
│   │   │   │   ├── fax_model.dart
│   │   │   │   └── fax_status_model.dart
│   │   │   ├── providers/fax_provider.dart
│   │   │   └── views/
│   │   │       ├── fax_intro_screen.dart
│   │   │       ├── select_document_screen.dart
│   │   │       ├── fax_preview_screen.dart
│   │   │       ├── recipient_details_screen.dart
│   │   │       ├── sending_fax_screen.dart
│   │   │       ├── fax_success_screen.dart
│   │   │       ├── fax_failed_screen.dart
│   │   │       ├── fax_history_screen.dart
│   │   │       ├── fax_empty_screen.dart
│   │   │       └── widgets/
│   │   │           ├── fax_history_tile.dart
│   │   │           └── fax_status_badge.dart
│   │   │
│   │   ├── articles/
│   │   │   ├── bindings/articles_binding.dart
│   │   │   ├── controllers/articles_controller.dart
│   │   │   ├── models/article_model.dart
│   │   │   ├── providers/articles_provider.dart
│   │   │   └── views/
│   │   │       ├── articles_screen.dart
│   │   │       ├── article_detail_screen.dart
│   │   │       ├── saved_articles_screen.dart
│   │   │       ├── articles_empty_screen.dart
│   │   │       └── widgets/
│   │   │           ├── article_card.dart
│   │   │           └── category_chip.dart
│   │   │
│   │   ├── profile/
│   │   │   ├── bindings/profile_binding.dart
│   │   │   ├── controllers/
│   │   │   │   ├── profile_controller.dart
│   │   │   │   └── settings_controller.dart
│   │   │   ├── models/profile_model.dart
│   │   │   ├── providers/profile_provider.dart
│   │   │   └── views/
│   │   │       ├── profile_screen.dart
│   │   │       ├── edit_profile_screen.dart
│   │   │       ├── change_password_screen.dart
│   │   │       ├── data_privacy_screen.dart
│   │   │       ├── delete_account_screen.dart
│   │   │       ├── account_deleted_screen.dart
│   │   │       ├── download_data_screen.dart
│   │   │       └── widgets/
│   │   │           ├── profile_menu_tile.dart
│   │   │           ├── logout_dialog.dart
│   │   │           └── delete_account_dialog.dart
│   │   │
│   │   ├── help_support/
│   │   │   ├── bindings/support_binding.dart
│   │   │   ├── controllers/support_controller.dart
│   │   │   ├── models/faq_model.dart
│   │   │   ├── providers/support_provider.dart
│   │   │   └── views/
│   │   │       ├── help_support_screen.dart       # FAQ
│   │   │       ├── contact_support_screen.dart
│   │   │       ├── message_sent_screen.dart
│   │   │       └── widgets/
│   │   │           └── faq_expansion_tile.dart
│   │   │
│   │   └── legal/
│   │       ├── bindings/legal_binding.dart
│   │       ├── controllers/legal_controller.dart
│   │       └── views/
│   │           ├── terms_conditions_screen.dart
│   │           └── privacy_policy_screen.dart
│   │
│   ├── routes/
│   │   ├── app_pages.dart
│   │   └── app_routes.dart
│   │
│   ├── shared/
│   │   └── widgets/
│   │       ├── custom_button.dart
│   │       ├── custom_textfield.dart
│   │       ├── custom_app_bar.dart
│   │       ├── custom_dialog.dart
│   │       ├── custom_bottom_nav.dart
│   │       ├── sky_background.dart          # cloud gradient wrapper
│   │       ├── loading_indicator.dart
│   │       ├── empty_state_widget.dart      # বারবার use হওয়া empty screens
│   │       ├── success_dialog.dart
│   │       ├── search_bar_widget.dart
│   │       └── toggle_switch_tile.dart
│   │
│   └── main.dart
│
└── pubspec.yaml

```
