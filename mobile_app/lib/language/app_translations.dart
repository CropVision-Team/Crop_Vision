// Centralized multi-language translation dictionary for CropVision
// Supported: English (en), Tamil (ta), Hindi (hi), Telugu (te), Marathi (mr), Kannada (kn)

const Map<String, Map<String, String>> kAppTranslations = {
  'en': {
    // App & Common
    'app_title': 'Crop Disease Detector',
    'app_name': 'CropVision',
    'tagline': 'AI-powered leaf diagnosis for farmers',
    'ok': 'OK',
    'cancel': 'Cancel',
    'save': 'Save',
    'error': 'Error',
    'loading': 'Loading...',
    'retry': 'Retry',
    'close': 'Close',
    'or': 'or',

    // Navigation & Top bar
    'field_dashboard': 'Field Dashboard',
    'settings': 'Settings',
    'switch_to_light': 'Switch to Light Mode',
    'switch_to_dark': 'Switch to Dark Mode',
    'log_out': 'Log Out',
    'back': 'Back',

    // Onboarding
    'skip': 'Skip',
    'get_started': 'Get Started',
    'next': 'Next',
    'onboarding_title_1': 'Capture a Leaf',
    'onboarding_desc_1':
        'Take a photo of any crop leaf, or upload one from your gallery - right from the field.',
    'onboarding_title_2': 'Instant Diagnosis',
    'onboarding_desc_2':
        'Get the disease name and severity stage (G0-G3) in seconds, grounded in real plant pathology.',
    'onboarding_title_3': 'Treatment Guidance',
    'onboarding_desc_3':
        'Receive specific treatment and prevention steps, plus an AI assistant for follow-up questions.',

    // Authentication
    'login_title': 'CropVision',
    'login_subtitle': 'Log in to check on your crops',
    'email': 'Email',
    'password': 'Password',
    'enter_valid_email': 'Enter a valid email',
    'minimum_6_chars': 'Minimum 6 characters',
    'log_in': 'Log In',
    'use_email_otp': 'Use email OTP instead',
    'continue_with_google': 'Continue with Google',
    'continue_with_apple': 'Continue with Apple',
    'dont_have_account': "Don't have an account? Sign Up",
    'create_account': 'Create Account',
    'full_name': 'Full Name',
    'required': 'Required',
    'sign_up': 'Sign Up',
    'email_otp_login': 'Email OTP Login',
    'signin_without_password': 'Sign in without a password',
    'send_otp': 'Send OTP',
    'resend_code': 'Resend code',
    'otp_label': '6-digit OTP',
    'verify_and_continue': 'Verify and Continue',
    'enter_valid_email_dot': 'Enter a valid email address.',
    'enter_6_digit_code': 'Enter the 6-digit code from your email.',
    'code_sent_message': 'A verification code was sent to your email.',
    'network_error_msg':
        "Network Error: Cannot connect to server. Please check your device's internet connection.",
    'too_many_requests': 'Too many requests. Wait a moment and try again.',

    // Dashboard / Home
    'scans_this_season': 'scans this season',
    'healthy': 'healthy',
    'needs_attention': 'needs attention',
    'quick_actions': 'Quick actions',
    'diagnose_leaf': 'Diagnose Leaf',
    'diagnose_leaf_subtitle': 'Take or upload a photo for instant analysis',
    'history': 'History',
    'calendar': 'Calendar',
    'assistant': 'Assistant',

    // Capture Screen
    'no_leaf_photo': 'No leaf photo yet',
    'take_or_choose_photo': 'Take a photo or choose one below',
    'camera': 'Camera',
    'upload': 'Upload',
    'analyze_leaf': 'Analyze Leaf',
    'verifying_image': 'Verifying image...',
    'uploading_image': 'Uploading image...',
    'classifying_disease': 'Classifying disease...',
    'estimating_severity': 'Estimating severity...',

    // Result Screen
    'diagnosis_result': 'Diagnosis Result',
    'verification_failed': 'Verification Failed',
    'retake_photo': 'Retake Photo',
    'crop_not_recognized': 'Crop Not Recognized',
    'crop_not_recognized_desc':
        'This crop or disease could not be confidently identified. It may not be one of the crops this model was trained on.',
    'confidence': 'Confidence',
    'try_another_photo': 'Try Another Photo',
    'recommended_treatment': 'Recommended Treatment',
    'no_recommendation': 'No recommendation available.',
    'prevention_guidance': 'Prevention Guidance',
    'no_prevention': 'No prevention guidance available.',
    'ask_ai_about_this': 'Ask AI Assistant about this',
    'track_this_crop': 'Track this crop in your calendar',
    'track_crop_subtitle':
        'Add its planting date to see growth stages and harvest timing.',
    'open_full_calendar': 'Open full crop calendar',
    'crop_calendar_bullet': 'Crop calendar •',
    'day_since_planting': 'since planting • planted',
    'expected_harvest': 'Expected first harvest:',

    // History Screen
    'diagnosis_history': 'Diagnosis History',
    'no_diagnoses_yet': 'No diagnoses yet',
    'unverified_image': 'Unverified image',

    // Calendar Screen
    'crop_calendar': 'Crop Calendar',
    'reminders': 'Reminders',
    'no_reminders_today': 'No reminders for this day',
    'add_reminder': 'Add Reminder',
    'title': 'Title',
    'description_optional': 'Description (optional)',
    'tracked_crops': 'Tracked Crops',
    'track_a_crop': 'Track a crop',
    'no_crops_tracked': 'No crops tracked yet',
    'no_growth_data': 'No growth data for this crop yet',
    'crop': 'Crop',
    'planted': 'Planted:',
    'change': 'Change',
    'track': 'Track',
    'day_prefix': 'Day',
    'stage_prefix': 'Stage',
    'of_label': 'of',
    'harvest_from': 'Harvest from',

    // Assistant Screen
    'ai_assistant': 'AI Assistant',
    'ask_about_crops': 'Ask me about your crops',
    'assistant_typing': 'Assistant is typing…',
    'ask_hint': 'Ask about your crop...',
    'assistant_error_fallback':
        "I couldn't reach the assistant right now. The API is temporarily experiencing high traffic or network delay. Please try sending your message again in a few moments.",
    'assistant_api_key_missing':
        'API key not configured. Please set the GEMINI_API_KEY environment variable.',

    // Settings Screen
    'account': 'Account',
    'not_signed_in': 'Not signed in',
    'preferences': 'Preferences',
    'dark_mode': 'Dark Mode',
    'using_dark_theme': 'Using dark theme',
    'using_light_theme': 'Using light theme',
    'reminder_notifications': 'Reminder notifications',
    'reminder_notifications_subtitle':
        'Get notified about crop calendar reminders',
    'language': 'Language',
    'select_language': 'Select Language',
    'data': 'Data',
    'about': 'About',
    'app_version': 'App version',
    'about_cropvision': 'About CropVision',
    'about_cropvision_desc':
        'AI-powered crop disease detection with real-time severity staging.',

    // Severity Stages & Indicators
    'severity_g0': 'Healthy',
    'severity_g1': 'Mild Infection',
    'severity_g2': 'Moderate Infection',
    'severity_g3': 'Critical Infection',
    'leaf_area_affected': 'leaf area affected',
    'of_leaf_area_affected': 'of leaf area affected',

    // Verification Rejection Reasons
    'err_file_not_image': 'File could not be read as an image.',
    'err_resolution_too_low':
        'Image resolution too low. Please retake closer to the leaf.',
    'err_too_dark': 'Image is too dark. Please retake in better lighting.',
    'err_overexposed': 'Image is overexposed. Please avoid direct glare/flash.',
    'err_too_blurry':
        'Image is too blurry. Please hold the camera steady and refocus.',
    'err_no_leaf_detected':
        'No crop leaf detected in this image. Please photograph a leaf directly.',
  },
  'ta': {
    // App & Common
    'app_title': 'பயிர் நோய் கண்டறிதல்',
    'app_name': 'CropVision',
    'tagline': 'விவசாயிகளுக்கான செயற்கை நுண்ணறிவு இலை நோய் கண்டறிதல்',
    'ok': 'சரி',
    'cancel': 'ரத்து செய்',
    'save': 'சேமி',
    'error': 'பிழை',
    'loading': 'ஏற்றுகிறது...',
    'retry': 'மீண்டும் முயற்சி செய்',
    'close': 'மூடு',
    'or': 'அல்லது',

    // Navigation & Top bar
    'field_dashboard': 'வயல் கட்டுப்பாட்டு பலகை',
    'settings': 'அமைப்புகள்',
    'switch_to_light': 'வெளிச்ச முறைக்கு மாறவும்',
    'switch_to_dark': 'இருண்ட முறைக்கு மாறவும்',
    'log_out': 'வெளியேறு',
    'back': 'பின்செல்',

    // Onboarding
    'skip': 'தவிர்',
    'get_started': 'தொடங்குங்கள்',
    'next': 'அடுத்து',
    'onboarding_title_1': 'இலையை படம் பிடிக்கவும்',
    'onboarding_desc_1':
        'வயலிலிருந்தே பயிர் இலையை புகைப்படம் எடுக்கவும் அல்லது கேலரியிலிருந்து பதிவேற்றவும்.',
    'onboarding_title_2': 'உடனடி நோய் கண்டறிதல்',
    'onboarding_desc_2':
        'தாவர நோயியல் அடிப்படையில் நொடிகளில் நோயின் பெயர் மற்றும் தீவிர நிலையை (G0-G3) அறியலாம்.',
    'onboarding_title_3': 'சிகிச்சை வழிகாட்டுதல்',
    'onboarding_desc_3':
        'குறிப்பிட்ட சிகிச்சை மற்றும் தடுப்பு முறைகளை பெறுங்கள், சந்தேகங்களுக்கு AI உதவியாளரிடம் கேளுங்கள்.',

    // Authentication
    'login_title': 'CropVision',
    'login_subtitle': 'உங்கள் பயிர்களை சரிபார்க்க உள்நுழையவும்',
    'email': 'மின்னஞ்சல்',
    'password': 'கடவுச்சொல்',
    'enter_valid_email': 'சரியான மின்னஞ்சலை உள்ளிடவும்',
    'minimum_6_chars': 'குறைந்தது 6 எழுத்துக்கள்',
    'log_in': 'உள்நுழைக',
    'use_email_otp': 'மின்னஞ்சல் OTP பயன்படுத்தவும்',
    'continue_with_google': 'Google மூலம் தொடரவும்',
    'continue_with_apple': 'Apple மூலம் தொடரவும்',
    'dont_have_account': 'கணக்கு இல்லையா? பதிவு செய்க',
    'create_account': 'கணக்கை உருவாக்கு',
    'full_name': 'முழு பெயர்',
    'required': 'தேவை',
    'sign_up': 'பதிவு செய்க',
    'email_otp_login': 'மின்னஞ்சல் OTP உள்நுழைவு',
    'signin_without_password': 'கடவுச்சொல் இன்றி உள்நுழையவும்',
    'send_otp': 'OTP அனுப்பு',
    'resend_code': 'மீண்டும் அனுப்பு',
    'otp_label': '6-இலக்க OTP',
    'verify_and_continue': 'சரிபார்த்து தொடரவும்',
    'enter_valid_email_dot': 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்.',
    'enter_6_digit_code':
        'உங்கள் மின்னஞ்சலில் வந்த 6-இலக்க குறியீட்டை உள்ளிடவும்.',
    'code_sent_message':
        'சரிபார்ப்புக் குறியீடு உங்கள் மின்னஞ்சலுக்கு அனுப்பப்பட்டது.',
    'network_error_msg':
        'பிணையப் பிழை: சேவையகத்துடன் இணைக்க முடியவில்லை. இணைய இணைப்பைச் சரிபார்க்கவும்.',
    'too_many_requests':
        'அதிக கோரிக்கைகள். சிறிது நேரம் கழித்து மீண்டும் முயற்சிக்கவும்.',

    // Dashboard / Home
    'scans_this_season': 'இந்த பருவத்தில் ஸ்கேன் செய்யப்பட்டவை',
    'healthy': 'ஆரோக்கியமானது',
    'needs_attention': 'கவனம் தேவை',
    'quick_actions': 'விரைவுச் செயல்கள்',
    'diagnose_leaf': 'இலையை பரிசோதிக்கவும்',
    'diagnose_leaf_subtitle':
        'உடனடி ஆய்வுக்கு புகைப்படம் எடுக்கவும் அல்லது பதிவேற்றவும்',
    'history': 'வரலாறு',
    'calendar': 'பயிர் காலண்டர்',
    'assistant': 'AI உதவியாளர்',

    // Capture Screen
    'no_leaf_photo': 'இலை புகைப்படம் இல்லை',
    'take_or_choose_photo':
        'புகைப்படம் எடுக்கவும் அல்லது கீழே தேர்ந்தெடுக்கவும்',
    'camera': 'கேமரா',
    'upload': 'பதிவேற்று',
    'analyze_leaf': 'இலையை பகுப்பாய்வு செய்க',
    'verifying_image': 'படம் சரிபார்க்கப்படுகிறது...',
    'uploading_image': 'படம் பதிவேற்றப்படுகிறது...',
    'classifying_disease': 'நோய் வகைப்படுத்தப்படுகிறது...',
    'estimating_severity': 'தீவிரம் கணக்கிடப்படுகிறது...',

    // Result Screen
    'diagnosis_result': 'பரிசோதனை முடிவு',
    'verification_failed': 'சரிபார்ப்பு தோல்வியடைந்தது',
    'retake_photo': 'மீண்டும் புகைப்படம் எடுக்கவும்',
    'crop_not_recognized': 'பயிர் அடையாளம் காணப்படவில்லை',
    'crop_not_recognized_desc':
        'இந்த பயிர் அல்லது நோய் உறுதியாக கண்டறியப்படவில்லை. இது பயிற்சி அளிக்கப்பட்ட பயிர்களில் ஒன்றாக இல்லாமல் இருக்கலாம்.',
    'confidence': 'நம்பகத்தன்மை',
    'try_another_photo': 'வேறு புகைப்படம் முயற்சிக்கவும்',
    'recommended_treatment': 'பரிந்துரைக்கப்பட்ட சிகிச்சை',
    'no_recommendation': 'பரிந்துரை ஏதும் கிடைக்கவில்லை.',
    'prevention_guidance': 'தடுப்பு வழிகாட்டுதல்',
    'no_prevention': 'தடுப்பு வழிகாட்டுதல் கிடைக்கவில்லை.',
    'ask_ai_about_this': 'இதைப்பற்றி AI உதவியாளரிடம் கேளுங்கள்',
    'track_this_crop': 'இந்த பயிரை உங்கள் காலண்டரில் கண்காணிக்கவும்',
    'track_crop_subtitle':
        'வளர்ச்சி நிலைகள் மற்றும் அறுவடை நேரத்தைக் காண நடவு தேதியைச் சேர்க்கவும்.',
    'open_full_calendar': 'முழு பயிர் காலண்டரைத் திறக்கவும்',
    'crop_calendar_bullet': 'பயிர் காலண்டர் •',
    'day_since_planting': 'நடவு செய்ததிலிருந்து நாட்கள் • நடவு தேதி',
    'expected_harvest': 'எதிர்பார்க்கப்படும் முதல் அறுவடை:',

    // History Screen
    'diagnosis_history': 'பரிசோதனை வரலாறு',
    'no_diagnoses_yet': 'இன்னும் பரிசோதனைகள் இல்லை',
    'unverified_image': 'சரிபார்க்கப்படாத படம்',

    // Calendar Screen
    'crop_calendar': 'பயிர் காலண்டர்',
    'reminders': 'நினைவூட்டல்கள்',
    'no_reminders_today': 'இந்த நாளுக்கு நினைவூட்டல்கள் இல்லை',
    'add_reminder': 'நினைவூட்டல் சேர்',
    'title': 'தலைப்பு',
    'description_optional': 'விளக்கம் (விருப்பத்தேர்வு)',
    'tracked_crops': 'கண்காணிக்கப்படும் பயிர்கள்',
    'track_a_crop': 'பயிரைக் கண்காணிக்கவும்',
    'no_crops_tracked': 'இன்னும் பயிர்கள் கண்காணிக்கப்படவில்லை',
    'no_growth_data': 'இந்த பயிருக்கு வளர்ச்சி தரவு இல்லை',
    'crop': 'பயிர்',
    'planted': 'நடவு:',
    'change': 'மாற்று',
    'track': 'கண்காணி',
    'day_prefix': 'நாள்',
    'stage_prefix': 'நிலை',
    'of_label': 'மொத்தத்தில்',
    'harvest_from': 'அறுவடை தொடக்கம்',

    // Assistant Screen
    'ai_assistant': 'AI உதவியாளர்',
    'ask_about_crops': 'உங்கள் பயிர்களைப் பற்றி என்னிடம் கேளுங்கள்',
    'assistant_typing': 'உதவியாளர் தட்டச்சு செய்கிறார்…',
    'ask_hint': 'உங்கள் பயிரைப் பற்றிக் கேளுங்கள்...',
    'assistant_error_fallback':
        'உதவியாளரை தற்போது அணுக முடியவில்லை. அதிக பயன்பாடு அல்லது பிணைய தாமதம் காரணமாக இருக்கலாம். சிறிது நேரம் கழித்து மீண்டும் முயற்சிக்கவும்.',
    'assistant_api_key_missing':
        'API விசை உள்ளமைக்கப்படவில்லை. GEMINI_API_KEY ஐ அமைக்கவும்.',

    // Settings Screen
    'account': 'கணக்கு',
    'not_signed_in': 'உள்நுழையவில்லை',
    'preferences': 'விருப்பத்தேர்வுகள்',
    'dark_mode': 'இருண்ட முறை',
    'using_dark_theme': 'இருண்ட தீம் பயன்படுத்தப்படுகிறது',
    'using_light_theme': 'வெளிச்ச தீம் பயன்படுத்தப்படுகிறது',
    'reminder_notifications': 'நினைவூட்டல் அறிவிப்புகள்',
    'reminder_notifications_subtitle':
        'பயிர் காலண்டர் நினைவூட்டல் அறிவிப்புகளைப் பெறுங்கள்',
    'language': 'மொழி',
    'select_language': 'மொழியைத் தேர்ந்தெடுக்கவும்',
    'data': 'தரவு',
    'about': 'பற்றி',
    'app_version': 'செயலி பதிப்பு',
    'about_cropvision': 'CropVision பற்றி',
    'about_cropvision_desc':
        'நிகழ்நேர தீவிர நிலையுடன் கூடிய AI-இயங்கும் பயிர் நோய் கண்டறிதல்.',

    // Severity Stages & Indicators
    'severity_g0': 'ஆரோக்கியமானது',
    'severity_g1': 'லேசான தொற்று',
    'severity_g2': 'மிதமான தொற்று',
    'severity_g3': 'கடுமையான தொற்று',
    'leaf_area_affected': 'இலை பரப்பு பாதிக்கப்பட்டுள்ளது',
    'of_leaf_area_affected': 'இலை பரப்பு பாதிக்கப்பட்டுள்ளது',

    // Verification Rejection Reasons
    'err_file_not_image': 'கோப்பை படமாக படிக்க முடியவில்லை.',
    'err_resolution_too_low':
        'படத்தின் தெளிவுத்திறன் மிகவும் குறைவாக உள்ளது. இலைக்கு அருகில் புகைப்படம் எடுக்கவும்.',
    'err_too_dark':
        'படம் மிகவும் இருட்டாக உள்ளது. நல்ல வெளிச்சத்தில் எடுக்கவும்.',
    'err_overexposed':
        'படம் மிகை வெளிச்சமாக உள்ளது. மின்னல் ஒளியைத் தவிர்க்கவும்.',
    'err_too_blurry':
        'படம் மிகவும் மங்கலாக உள்ளது. கைகளை அசையாமல் பிடித்து எடுக்கவும்.',
    'err_no_leaf_detected':
        'இப்படத்தில் பயிர் இலை கண்டறியப்படவில்லை. இலையை நேரடியாக புகைப்படம் எடுக்கவும்.',
  },
  'hi': {
    // App & Common
    'app_title': 'फसल रोग संसूचक',
    'app_name': 'CropVision',
    'tagline': 'किसानों के लिए एआई-संचालित पत्ती रोग निदान',
    'ok': 'ठीक है',
    'cancel': 'रद्द करें',
    'save': 'सहेजें',
    'error': 'त्रुटि',
    'loading': 'लोड हो रहा है...',
    'retry': 'पुनः प्रयास करें',
    'close': 'बंद करें',
    'or': 'या',

    // Navigation & Top bar
    'field_dashboard': 'खेत डैशबोर्ड',
    'settings': 'सेटिंग्स',
    'switch_to_light': 'लाइट मोड में बदलें',
    'switch_to_dark': 'डार्क मोड में बदलें',
    'log_out': 'लॉग आउट',
    'back': 'वापस',

    // Onboarding
    'skip': 'छोड़ें',
    'get_started': 'शुरू करें',
    'next': 'आगे',
    'onboarding_title_1': 'पत्ती की तस्वीर लें',
    'onboarding_desc_1':
        'खेत से सीधे किसी भी फसल की पत्ती की तस्वीर लें या गैलरी से अपलोड करें।',
    'onboarding_title_2': 'त्वरित रोग निदान',
    'onboarding_desc_2':
        'वास्तविक पादप विकृति विज्ञान के आधार पर कुछ ही सेकंड में रोग का नाम और गंभीरता स्तर (G0-G3) जानें।',
    'onboarding_title_3': 'उपचार मार्गदर्शन',
    'onboarding_desc_3':
        'विशिष्ट उपचार और रोकथाम के उपाय प्राप्त करें, और अतिरिक्त प्रश्नों के लिए एआई सहायक से पूछें।',

    // Authentication
    'login_title': 'CropVision',
    'login_subtitle': 'अपनी फसलों की स्थिति जांचने के लिए लॉग इन करें',
    'email': 'ईमेल',
    'password': 'पासवर्ड',
    'enter_valid_email': 'मान्य ईमेल दर्ज करें',
    'minimum_6_chars': 'न्यूनतम 6 वर्ण',
    'log_in': 'लॉग इन करें',
    'use_email_otp': 'ईमेल ओटीपी का उपयोग करें',
    'continue_with_google': 'Google के साथ जारी रखें',
    'continue_with_apple': 'Apple के साथ जारी रखें',
    'dont_have_account': 'खाता नहीं है? साइन अप करें',
    'create_account': 'खाता बनाएं',
    'full_name': 'पूरा नाम',
    'required': 'आवश्यक',
    'sign_up': 'साइन अप करें',
    'email_otp_login': 'ईमेल ओटीपी लॉगिन',
    'signin_without_password': 'पासवर्ड के बिना साइन इन करें',
    'send_otp': 'ओटीपी भेजें',
    'resend_code': 'पुनः भेजें',
    'otp_label': '6-अंकों का ओटीपी',
    'verify_and_continue': 'सत्यापित करें और आगे बढ़ें',
    'enter_valid_email_dot': 'एक मान्य ईमेल पता दर्ज करें।',
    'enter_6_digit_code': 'ईमेल से 6 अंकों का कोड दर्ज करें।',
    'code_sent_message': 'सत्यापन कोड आपके ईमेल पर भेजा गया है।',
    'network_error_msg':
        'नेटवर्क त्रुटि: सर्वर से कनेक्ट नहीं हो पा रहा है। इंटरनेट कनेक्शन जांचें।',
    'too_many_requests':
        'बहुत अधिक अनुरोध। कृपया कुछ समय बाद पुनः प्रयास करें।',

    // Dashboard / Home
    'scans_this_season': 'इस मौसम के स्कैन',
    'healthy': 'स्वस्थ',
    'needs_attention': 'ध्यान देने योग्य',
    'quick_actions': 'त्वरित क्रियाएं',
    'diagnose_leaf': 'पत्ती की जांच करें',
    'diagnose_leaf_subtitle':
        'त्वरित विश्लेषण के लिए फोटो खींचें या अपलोड करें',
    'history': 'इतिहास',
    'calendar': 'फसल कैलेंडर',
    'assistant': 'एआई सहायक',

    // Capture Screen
    'no_leaf_photo': 'अभी तक कोई फोटो नहीं',
    'take_or_choose_photo': 'फोटो खींचें या नीचे से चुनें',
    'camera': 'कैमरा',
    'upload': 'अपलोड',
    'analyze_leaf': 'पत्ती का विश्लेषण करें',
    'verifying_image': 'छवि सत्यापित की जा रही है...',
    'uploading_image': 'छवि अपलोड की जा रही है...',
    'classifying_disease': 'रोग की पहचान की जा रही है...',
    'estimating_severity': 'गंभीरता का अनुमान लगाया जा रहा है...',

    // Result Screen
    'diagnosis_result': 'निदान परिणाम',
    'verification_failed': 'सत्यापन विफल',
    'retake_photo': 'पुनः फोटो लें',
    'crop_not_recognized': 'फसल पहचानी नहीं गई',
    'crop_not_recognized_desc':
        'इस फसल या रोग की स्पष्ट पहचान नहीं हो सकी। हो सकता है यह समर्थित फसलों में न हो।',
    'confidence': 'सटीकता',
    'try_another_photo': 'दूसरी फोटो आजमाएं',
    'recommended_treatment': 'अनुशंसित उपचार',
    'no_recommendation': 'कोई सिफारिश उपलब्ध नहीं है।',
    'prevention_guidance': 'रोकथाम मार्गदर्शन',
    'no_prevention': 'कोई रोकथाम मार्गदर्शन उपलब्ध नहीं है।',
    'ask_ai_about_this': 'एआई सहायक से इसके बारे में पूछें',
    'track_this_crop': 'कैलेंडर में इस फसल को ट्रैक करें',
    'track_crop_subtitle':
        'विकास के चरण और कटाई का समय देखने के लिए बुवाई की तारीख जोड़ें।',
    'open_full_calendar': 'पूरा फसल कैलेंडर खोलें',
    'crop_calendar_bullet': 'फसल कैलेंडर •',
    'day_since_planting': 'बुवाई के बाद के दिन • बुवाई तिथि',
    'expected_harvest': 'अपेक्षित पहली कटाई:',

    // History Screen
    'diagnosis_history': 'निदान इतिहास',
    'no_diagnoses_yet': 'अभी तक कोई निदान नहीं',
    'unverified_image': 'असत्यापित छवि',

    // Calendar Screen
    'crop_calendar': 'फसल कैलेंडर',
    'reminders': 'अनुस्मारक',
    'no_reminders_today': 'आज के लिए कोई अनुस्मारक नहीं',
    'add_reminder': 'अनुस्मारक जोड़ें',
    'title': 'शीर्षक',
    'description_optional': 'विवरण (वैकल्पिक)',
    'tracked_crops': 'ट्रैक की गई फसलें',
    'track_a_crop': 'फसल ट्रैक करें',
    'no_crops_tracked': 'अभी तक कोई फसल ट्रैक नहीं की गई',
    'no_growth_data': 'इस फसल के लिए कोई विकास डेटा नहीं है',
    'crop': 'फसल',
    'planted': 'बुवाई:',
    'change': 'बदलें',
    'track': 'ट्रैक करें',
    'day_prefix': 'दिन',
    'stage_prefix': 'चरण',
    'of_label': 'में से',
    'harvest_from': 'कटाई प्रारंभ',

    // Assistant Screen
    'ai_assistant': 'एआई सहायक',
    'ask_about_crops': 'अपनी फसलों के बारे में मुझसे पूछें',
    'assistant_typing': 'सहायक टाइप कर रहा है…',
    'ask_hint': 'अपनी फसल के बारे में पूछें...',
    'assistant_error_fallback':
        'सहायक से वर्तमान में संपर्क नहीं हो सका। नेटवर्क या उच्च ट्रैफिक की समस्या हो सकती है। कृपया थोड़ी देर बाद पुनः प्रयास करें।',
    'assistant_api_key_missing':
        'एपीआई कुंजी कॉन्फ़िगर नहीं है। कृपया GEMINI_API_KEY सेट करें।',

    // Settings Screen
    'account': 'खाता',
    'not_signed_in': 'साइन इन नहीं हैं',
    'preferences': 'प्राथमिकताएं',
    'dark_mode': 'डार्क मोड',
    'using_dark_theme': 'डार्क थीम सक्रिय है',
    'using_light_theme': 'लाइट थीम सक्रिय है',
    'reminder_notifications': 'अनुस्मारक सूचनाएं',
    'reminder_notifications_subtitle': 'फसल कैलेंडर अनुस्मारक प्राप्त करें',
    'language': 'भाषा',
    'select_language': 'भाषा चुनें',
    'data': 'डेटा',
    'about': 'ऐप के बारे में',
    'app_version': 'ऐप संस्करण',
    'about_cropvision': 'CropVision के बारे में',
    'about_cropvision_desc':
        'वास्तविक समय गंभीरता के साथ एआई-संचालित फसल रोग निदान प्रणाली।',

    // Severity Stages & Indicators
    'severity_g0': 'स्वस्थ',
    'severity_g1': 'हल्का संक्रमण',
    'severity_g2': 'मध्यम संक्रमण',
    'severity_g3': 'गंभीर संक्रमण',
    'leaf_area_affected': 'पत्ती का प्रभावित हिस्सा',
    'of_leaf_area_affected': 'पत्ती का प्रभावित हिस्सा',

    // Verification Rejection Reasons
    'err_file_not_image': 'फ़ाइल को छवि के रूप में नहीं पढ़ा जा सका।',
    'err_resolution_too_low':
        'छवि रिज़ॉल्यूशन बहुत कम है। कृपया पत्ती के करीब से फोटो लें।',
    'err_too_dark': 'छवि बहुत अंधेरी है। कृपया बेहतर रोशनी में फोटो लें।',
    'err_overexposed': 'छवि में अत्यधिक रोशनी है। सीधी चमक या फ्लैश से बचें।',
    'err_too_blurry': 'छवि बहुत धुंधली है। कैमरे को स्थिर रखें और फोकस करें।',
    'err_no_leaf_detected':
        'इस छवि में फसल की पत्ती नहीं मिली। कृपया सीधे पत्ती की फोटो लें।',
  },
  'te': {
    // App & Common
    'app_title': 'పంట వ్యాధి గుర్తింపు',
    'app_name': 'CropVision',
    'tagline': 'రైతుల కోసం ఏఐ ఆధారిత ఆకు వ్యాధి నిర్ధారణ',
    'ok': 'సరే',
    'cancel': 'రద్దు చేయండి',
    'save': 'భద్రపరచు',
    'error': 'లోపం',
    'loading': 'లోడ్ అవుతోంది...',
    'retry': 'మళ్లీ ప్రయత్నించండి',
    'close': 'మూసివేయి',
    'or': 'లేదా',

    // Navigation & Top bar
    'field_dashboard': 'ఫీల్డ్ డ్యాష్‌బోర్డ్',
    'settings': 'సెట్టింగ్‌లు',
    'switch_to_light': 'లైట్ మోడ్‌కి మారండి',
    'switch_to_dark': 'డార్క్ మోడ్‌కి మారండి',
    'log_out': 'లాగ్ అవుట్',
    'back': 'వెనుకకు',

    // Onboarding
    'skip': 'దాటవేయి',
    'get_started': 'ప్రారంభించండి',
    'next': 'తరువాత',
    'onboarding_title_1': 'ఆకు ఫోటో తీయండి',
    'onboarding_desc_1':
        'పొలంలో ఉన్నప్పుడే పంట ఆకు ఫోటో తీయండి లేదా గ్యాలరీ నుండి అప్‌లోడ్ చేయండి.',
    'onboarding_title_2': 'తక్షణ వ్యాధి నిర్ధారణ',
    'onboarding_desc_2':
        'మొక్కల వ్యాధి శాస్త్రం ఆధారంగా సెకన్లలో వ్యాధి పేరు మరియు తీవ్రత స్థాయిని (G0-G3) తెలుసుకోండి.',
    'onboarding_title_3': 'చికిత్స మార్గదర్శకత్వం',
    'onboarding_desc_3':
        'నిర్దిష్ట చికిత్స మరియు నివారణ సూచనలను పొందండి, సందేహాల కోసం ఏఐ అసిస్టెంట్‌ని అడగండి.',

    // Authentication
    'login_title': 'CropVision',
    'login_subtitle': 'మీ పంటలను పరిశీలించడానికి లాగిన్ అవ్వండి',
    'email': 'ఈమెయిల్',
    'password': 'పాస్‌వర్డ్',
    'enter_valid_email': 'సరైన ఈమెయిల్‌ను నమోదు చేయండి',
    'minimum_6_chars': 'కనీసం 6 అక్షరాలు ఉండాలి',
    'log_in': 'లాగిన్ అవ్వండి',
    'use_email_otp': 'ఈమెయిల్ OTP ఉపయోగించండి',
    'continue_with_google': 'Google తో కొనసాగించండి',
    'continue_with_apple': 'Apple తో కొనసాగించండి',
    'dont_have_account': 'ఖాతా లేదా? సైన్ అప్ చేయండి',
    'create_account': 'ఖాతాను సృష్టించండి',
    'full_name': 'పూర్తి పేరు',
    'required': 'తప్పనిసరి',
    'sign_up': 'సైన్ అప్ చేయండి',
    'email_otp_login': 'ఈమెయిల్ OTP లాగిన్',
    'signin_without_password': 'పాస్‌వర్డ్ లేకుండా సైన్ ఇన్ అవ్వండి',
    'send_otp': 'OTP పంపండి',
    'resend_code': 'మళ్లీ పంపండి',
    'otp_label': '6-అంకెల OTP',
    'verify_and_continue': 'ధృవీకరించి కొనసాగించండి',
    'enter_valid_email_dot': 'సరైన ఈమెయిల్ చిరునామాను నమోదు చేయండి.',
    'enter_6_digit_code': 'ఈమెయిల్ నుండి 6 అంకెల కోడ్‌ను నమోదు చేయండి.',
    'code_sent_message': 'ధృవీకరణ కోడ్ మీ ఈమెయిల్‌కు పంపబడింది.',
    'network_error_msg':
        'నెట్‌వర్క్ లోపం: సర్వర్‌తో కనెక్ట్ కాలేకపోతోంది. ఇంటర్నెట్ కనెక్షన్‌ని తనిఖీ చేయండి.',
    'too_many_requests':
        'చాలా అభ్యర్థనలు వచ్చాయి. దయచేసి కాసేపటి తర్వాత మళ్లీ ప్రయత్నించండి.',

    // Dashboard / Home
    'scans_this_season': 'ఈ సీజన్ స్కాన్‌లు',
    'healthy': 'ఆరోగ్యకరమైనవి',
    'needs_attention': 'శ్రద్ధ అవసరం',
    'quick_actions': 'శీఘ్ర చర్యలు',
    'diagnose_leaf': 'ఆకును పరీక్షించండి',
    'diagnose_leaf_subtitle':
        'తక్షణ విశ్లేషణ కోసం ఫోటో తీయండి లేదా అప్‌లోడ్ చేయండి',
    'history': 'చరిత్ర',
    'calendar': 'పంట క్యాలెండర్',
    'assistant': 'ఏఐ సహాయకుడు',

    // Capture Screen
    'no_leaf_photo': 'ఇంకా ఫోటో తీయలేదు',
    'take_or_choose_photo': 'ఫోటో తీయండి లేదా క్రింద ఎంచుకోండి',
    'camera': 'కెమెరా',
    'upload': 'అప్‌లోడ్',
    'analyze_leaf': 'ఆకును విశ్లేషించండి',
    'verifying_image': 'చిత్రం ధృవీకరించబడుతోంది...',
    'uploading_image': 'చిత్రం అప్‌లోడ్ అవుతోంది...',
    'classifying_disease': 'వ్యాధిని గుర్తిస్తోంది...',
    'estimating_severity': 'తీవ్రతను అంచనా వేస్తోంది...',

    // Result Screen
    'diagnosis_result': 'నిర్ధారణ ఫలితం',
    'verification_failed': 'ధృవీకరణ విఫలమైంది',
    'retake_photo': 'మళ్లీ ఫోటో తీయండి',
    'crop_not_recognized': 'పంట గుర్తించబడలేదు',
    'crop_not_recognized_desc':
        'ఈ పంట లేదా వ్యాధి స్పష్టంగా గుర్తించబడలేదు. ఇది మద్దతు ఉన్న పంటలలో ఉండకపోవచ్చు.',
    'confidence': 'ఖచ్చితత్వం',
    'try_another_photo': 'మరొక ఫోటో ప్రయత్నించండి',
    'recommended_treatment': 'సిఫార్సు చేయబడిన చికిత్స',
    'no_recommendation': 'సిఫార్సు అందుబాటులో లేదు.',
    'prevention_guidance': 'నివారణ మార్గదర్శకత్వం',
    'no_prevention': 'నివారణ సూచనలు అందుబాటులో లేవు.',
    'ask_ai_about_this': 'దీని గురించి ఏఐ సహాయకుడిని అడగండి',
    'track_this_crop': 'క్యాలెండర్‌లో ఈ పంటను ట్రాక్ చేయండి',
    'track_crop_subtitle':
        'ఎదుగుదల దశలు మరియు కోత సమయాన్ని తెలుసుకోవడానికి నాటిన తేదీని జోడించండి.',
    'open_full_calendar': 'పూర్తి పంట క్యాలెండర్‌ను తెరవండి',
    'crop_calendar_bullet': 'పంట క్యాలెండర్ •',
    'day_since_planting': 'నాటినప్పటి నుండి రోజులు • నాటిన తేదీ',
    'expected_harvest': 'మొదటి కోత అంచనా తేదీ:',

    // History Screen
    'diagnosis_history': 'నిర్ధారణ చరిత్ర',
    'no_diagnoses_yet': 'ఇంకా ఎటువంటి నిర్ధారణలు లేవు',
    'unverified_image': 'ధృవీకరించబడని చిత్రం',

    // Calendar Screen
    'crop_calendar': 'పంట క్యాలెండర్',
    'reminders': 'రిమైండర్‌లు',
    'no_reminders_today': 'ఈ రోజుకు రిమైండర్‌లు లేవు',
    'add_reminder': 'రిమైండర్ జోడించండి',
    'title': 'శీర్షిక',
    'description_optional': 'వివరణ (ఐచ్ఛికం)',
    'tracked_crops': 'ట్రాక్ చేయబడుతున్న పంటలు',
    'track_a_crop': 'పంటను ట్రాక్ చేయండి',
    'no_crops_tracked': 'ఇంకా పంటలేవీ ట్రాక్ చేయబడలేదు',
    'no_growth_data': 'ఈ పంటకు ఎదుగుదల సమాచారం లేదు',
    'crop': 'పంట',
    'planted': 'నాటిన తేదీ:',
    'change': 'మార్చండి',
    'track': 'ట్రాక్ చేయండి',
    'day_prefix': 'రోజు',
    'stage_prefix': 'దశ',
    'of_label': 'మొత్తంలో',
    'harvest_from': 'కోత ప్రారంభం',

    // Assistant Screen
    'ai_assistant': 'ఏఐ సహాయకుడు',
    'ask_about_crops': 'మీ పంటల గురించి నన్ను అడగండి',
    'assistant_typing': 'సహాయకుడు టైప్ చేస్తున్నాడు…',
    'ask_hint': 'మీ పంట గురించి అడగండి...',
    'assistant_error_fallback':
        'సహాయకుడిని ప్రస్తుతం సంప్రదించలేకపోయాము. నెట్‌వర్క్ సమస్య లేదా ఎక్కువ ట్రాఫిక్ ఉండవచ్చు. దయచేసి కొద్దిసేపటి తర్వాత మళ్లీ ప్రయత్నించండి.',
    'assistant_api_key_missing':
        'API కీ కాన్ఫిగర్ చేయబడలేదు. దయచేసి GEMINI_API_KEY ని సెట్ చేయండి.',

    // Settings Screen
    'account': 'ఖాతా',
    'not_signed_in': 'సైన్ ఇన్ కాలేదు',
    'preferences': 'ప్రాధాన్యతలు',
    'dark_mode': 'డార్క్ మోడ్',
    'using_dark_theme': 'డార్క్ థీమ్ ఉపయోగిస్తున్నారు',
    'using_light_theme': 'లైట్ థీమ్ ఉపయోగిస్తున్నారు',
    'reminder_notifications': 'రిమైండర్ నోటిఫికేషన్‌లు',
    'reminder_notifications_subtitle':
        'పంట క్యాలెండర్ రిమైండర్ నోటిఫికేషన్‌లను పొందండి',
    'language': 'భాష',
    'select_language': 'భాషను ఎంచుకోండి',
    'data': 'డేటా',
    'about': 'గురించి',
    'app_version': 'యాప్ వెర్షన్',
    'about_cropvision': 'CropVision గురించి',
    'about_cropvision_desc':
        'నిజ-సమయ తీవ్రతతో కూడిన ఏఐ ఆధారిత పంట వ్యాధి నిర్ధారణ వ్యవస్థ.',

    // Severity Stages & Indicators
    'severity_g0': 'ఆరోగ్యకరమైనది',
    'severity_g1': 'తేలికపాటి సంక్రమణ',
    'severity_g2': 'మితమైన సంక్రమణ',
    'severity_g3': 'తీవ్రమైన సంక్రమణ',
    'leaf_area_affected': 'ఆకు విస్తీర్ణం దెబ్బతింది',
    'of_leaf_area_affected': 'ఆకు విస్తీర్ణం దెబ్బతింది',

    // Verification Rejection Reasons
    'err_file_not_image': 'ఫైల్‌ను చిత్రంగా చదవలేకపోయాము.',
    'err_resolution_too_low':
        'చిత్రం రిజల్యూషన్ చాలా తక్కువగా ఉంది. దయచేసి ఆకుకు దగ్గరగా ఫోటో తీయండి.',
    'err_too_dark': 'చిత్రం చాలా చీకటిగా ఉంది. దయచేసి మంచి వెలుతురులో తీయండి.',
    'err_overexposed':
        'చిత్రం చాలా ప్రకాశవంతంగా ఉంది. కాంతి మెరుపులను నివారించండి.',
    'err_too_blurry':
        'చిత్రం చాలా అస్పష్టంగా ఉంది. కెమెరాను కదలకుండా ఉంచి ఫోకస్ చేయండి.',
    'err_no_leaf_detected':
        'ఈ చిత్రంలో పంట ఆకు గుర్తించబడలేదు. నేరుగా ఆకు ఫోటో తీయండి.',
  },
  'mr': {
    // App & Common
    'app_title': 'पीक रोग शोधक',
    'app_name': 'CropVision',
    'tagline': 'शेतकऱ्यांसाठी एआय-आधारित पान रोग निदान',
    'ok': 'ठीक आहे',
    'cancel': 'रद्द करा',
    'save': 'जतन करा',
    'error': 'त्रुटी',
    'loading': 'लोड होत आहे...',
    'retry': 'पुन्हा प्रयत्न करा',
    'close': 'बंद करा',
    'or': 'किंवा',

    // Navigation & Top bar
    'field_dashboard': 'शेत डॅशबोर्ड',
    'settings': 'सेटिंग्ज',
    'switch_to_light': 'लाइट मोड करा',
    'switch_to_dark': 'डार्क मोड करा',
    'log_out': 'लॉग आउट',
    'back': 'मागे',

    // Onboarding
    'skip': 'वगळा',
    'get_started': 'सुरू करा',
    'next': 'पुढे',
    'onboarding_title_1': 'पानाचा फोटो घ्या',
    'onboarding_desc_1':
        'शेतातून थेट कोणत्याही पिकाच्या पानाचा फोटो काढा किंवा गॅलरीतून अपलोड करा.',
    'onboarding_title_2': 'त्वरित रोग निदान',
    'onboarding_desc_2':
        'वनस्पती विकृती विज्ञानावर आधारित काही सेकंदात रोगाचे नाव आणि तीव्रता पातळी (G0-G3) जाणून घ्या.',
    'onboarding_title_3': 'उपचार मार्गदर्शन',
    'onboarding_desc_3':
        'विशिष्ट उपचार आणि प्रतिबंधात्मक उपाय मिळवा, अधिक प्रश्नांसाठी एआय सहाय्यकाला विचारा.',

    // Authentication
    'login_title': 'CropVision',
    'login_subtitle': 'तुमच्या पिकांची पाहणी करण्यासाठी लॉग इन करा',
    'email': 'ईमेल',
    'password': 'पासवर्ड',
    'enter_valid_email': 'वैध ईमेल प्रविष्ट करा',
    'minimum_6_chars': 'किमान 6 वर्ण आवश्यक',
    'log_in': 'लॉग इन करा',
    'use_email_otp': 'ईमेल ओटीपी वापरा',
    'continue_with_google': 'Google सह सुरू ठेवा',
    'continue_with_apple': 'Apple सह सुरू ठेवा',
    'dont_have_account': 'खाते नाही? साइन अप करा',
    'create_account': 'खाते तयार करा',
    'full_name': 'पूर्ण नाव',
    'required': 'आवश्यक',
    'sign_up': 'साइन अप करा',
    'email_otp_login': 'ईमेल ओटीपी लॉगिन',
    'signin_without_password': 'पासवर्डशिवाय साइन इन करा',
    'send_otp': 'ओटीपी पाठवा',
    'resend_code': 'पुन्हा पाठवा',
    'otp_label': '6-अंकी ओटीपी',
    'verify_and_continue': 'पडताळणी करा आणि पुढे जा',
    'enter_valid_email_dot': 'वैध ईमेल पत्ता प्रविष्ट करा.',
    'enter_6_digit_code': 'ईमेलमधील 6-अंकी कोड प्रविष्ट करा.',
    'code_sent_message': 'पडताळणी कोड तुमच्या ईमेलवर पाठवला गेला आहे.',
    'network_error_msg':
        'नेटवर्क त्रुटी: सर्व्हरशी संपर्क होऊ शकला नाही. इंटरनेट कनेक्शन तपासा.',
    'too_many_requests':
        'खूप विनंत्या आल्या आहेत. कृपया थोड्या वेळाने प्रयत्न करा.',

    // Dashboard / Home
    'scans_this_season': 'हंगामातील स्कॅन',
    'healthy': 'निरोगी',
    'needs_attention': 'लक्ष देणे गरजेचे',
    'quick_actions': 'जलद कृती',
    'diagnose_leaf': 'पानाची तपासणी करा',
    'diagnose_leaf_subtitle': 'त्वरित विश्लेषणासाठी फोटो काढा किंवा अपलोड करा',
    'history': 'इतिहास',
    'calendar': 'पीक कॅलेंडर',
    'assistant': 'एआय सहाय्यक',

    // Capture Screen
    'no_leaf_photo': 'अजून कोणताही फोटो नाही',
    'take_or_choose_photo': 'फोटो काढा किंवा खालील पर्यायातून निवडा',
    'camera': 'कॅमेरा',
    'upload': 'अपलोड',
    'analyze_leaf': 'पानाचे विश्लेषण करा',
    'verifying_image': 'प्रतिमा पडताळली जात आहे...',
    'uploading_image': 'प्रतिमा अपलोड होत आहे...',
    'classifying_disease': 'रोगाचे वर्गीकरण सुरू आहे...',
    'estimating_severity': 'तीव्रतेचा अंदाज लावला जात आहे...',

    // Result Screen
    'diagnosis_result': 'निदान निकाल',
    'verification_failed': 'पडताळणी अयशस्वी',
    'retake_photo': 'पुन्हा फोटो घ्या',
    'crop_not_recognized': 'पीक ओळखता आले नाही',
    'crop_not_recognized_desc':
        'हे पीक किंवा रोग खात्रीशीरपणे ओळखता आले नाही. हे प्रशिक्षित पिकांपैकी नसावे.',
    'confidence': 'अचूकता',
    'try_another_photo': 'दुसरा फोटो वापरून पहा',
    'recommended_treatment': 'शिफारस केलेले उपचार',
    'no_recommendation': 'कोणतीही शिफारस उपलब्ध नाही.',
    'prevention_guidance': 'प्रतिबंध मार्गदर्शन',
    'no_prevention': 'कोणतेही प्रतिबंध मार्गदर्शन उपलब्ध नाही.',
    'ask_ai_about_this': 'याबद्दल एआय सहाय्यकाला विचारा',
    'track_this_crop': 'कॅलेंडरमध्ये हे पीक ट्रॅक करा',
    'track_crop_subtitle':
        'वाढीचे टप्पे आणि काढणीची वेळ पाहण्यासाठी लागवडीची तारीख जोडा.',
    'open_full_calendar': 'पूर्ण पीक कॅलेंडर उघडा',
    'crop_calendar_bullet': 'पीक कॅलेंडर •',
    'day_since_planting': 'लागवडीपासूनचे दिवस • लागवड तारीख',
    'expected_harvest': 'अपेक्षित पहिली काढणी:',

    // History Screen
    'diagnosis_history': 'निदान इतिहास',
    'no_diagnoses_yet': 'अजून कोणतेही निदान नाही',
    'unverified_image': 'अपडताळलेली प्रतिमा',

    // Calendar Screen
    'crop_calendar': 'पीक कॅलेंडर',
    'reminders': 'स्मरणपत्रे',
    'no_reminders_today': 'या दिवसासाठी स्मरणपत्र नाही',
    'add_reminder': 'स्मरणपत्र जोडा',
    'title': 'शीर्षक',
    'description_optional': 'वर्णन (पर्यायी)',
    'tracked_crops': 'ट्रॅक केलेली पिके',
    'track_a_crop': 'पीक ट्रॅक करा',
    'no_crops_tracked': 'अद्याप कोणतेही पीक ट्रॅक केलेले नाही',
    'no_growth_data': 'या पिकासाठी वाढीचा डेटा उपलब्ध नाही',
    'crop': 'पीक',
    'planted': 'लागवड:',
    'change': 'बदला',
    'track': 'ट्रॅक करा',
    'day_prefix': 'दिवस',
    'stage_prefix': 'टप्पा',
    'of_label': 'पैकी',
    'harvest_from': 'काढणी सुरू',

    // Assistant Screen
    'ai_assistant': 'एआय सहाय्यक',
    'ask_about_crops': 'मला तुमच्या पिकांबद्दल विचारा',
    'assistant_typing': 'सहाय्यक टाइप करत आहे…',
    'ask_hint': 'तुमच्या पिकाबद्दल विचारा...',
    'assistant_error_fallback':
        'सहाय्यकाशी सध्या संपर्क साधता येत नाही. नेटवर्क किंवा जास्त ट्रॅफिकची समस्या असू शकते. कृपया थोड्या वेळाने पुन्हा प्रयत्न करा.',
    'assistant_api_key_missing':
        'एपीआय की कॉन्फिगर केलेली नाही. कृपया GEMINI_API_KEY सेट करा.',

    // Settings Screen
    'account': 'खाते',
    'not_signed_in': 'साइन इन केलेले नाही',
    'preferences': 'प्राधान्ये',
    'dark_mode': 'डार्क मोड',
    'using_dark_theme': 'डार्क थीम सुरू आहे',
    'using_light_theme': 'लाइट थीम सुरू आहे',
    'reminder_notifications': 'स्मरणपत्र सूचना',
    'reminder_notifications_subtitle': 'पीक कॅलेंडर स्मरणपत्र सूचना मिळवा',
    'language': 'भाषा',
    'select_language': 'भाषा निवडा',
    'data': 'डेटा',
    'about': 'अ‍ॅपबद्दल',
    'app_version': 'अ‍ॅप आवृत्ती',
    'about_cropvision': 'CropVision बद्दल',
    'about_cropvision_desc':
        'रिअल-टाइम तीव्रतेसह एआय-संचालित पीक रोग निदान प्रणाली.',

    // Severity Stages & Indicators
    'severity_g0': 'निरोगी',
    'severity_g1': 'सौम्य संसर्ग',
    'severity_g2': 'मध्यम संसर्ग',
    'severity_g3': 'गंभीर संसर्ग',
    'leaf_area_affected': 'पानाचा बाधित भाग',
    'of_leaf_area_affected': 'पानाचा बाधित भाग',

    // Verification Rejection Reasons
    'err_file_not_image': 'फाइल प्रतिमा म्हणून वाचता आली नाही.',
    'err_resolution_too_low':
        'प्रतिमा रिझोल्यूशन खूप कमी आहे. कृपया पानाच्या जवळून फोटो काढा.',
    'err_too_dark': 'प्रतिमा खूप अंधारी आहे. चांगल्या प्रकाशात फोटो घ्या.',
    'err_overexposed':
        'प्रतिमेमध्ये जास्त प्रकाश आहे. थेट चमक किंवा फ्लॅश टाळा.',
    'err_too_blurry': 'प्रतिमा खूप अस्पष्ट आहे. कॅमेरा स्थिर ठेवून फोकस करा.',
    'err_no_leaf_detected':
        'या प्रतिमेमध्ये पिकाचे पान आढळले नाही. थेट पानाचा फोटो काढा.',
  },
  'kn': {
    // App & Common
    'app_title': 'ಬೆಳೆ ರೋಗ ಪತ್ತೆಕಾರಕ',
    'app_name': 'CropVision',
    'tagline': 'ರೈತರಿಗಾಗಿ ಕೃತಕ ಬುದ್ಧಿಮತ್ತೆ ಆಧಾರಿತ ಎಲೆ ರೋಗ ಪತ್ತೆ',
    'ok': 'ಸರಿ',
    'cancel': 'ರದ್ದುಮಾಡಿ',
    'save': 'ಉಳಿಸಿ',
    'error': 'ದೋಷ',
    'loading': 'ಲೋಡ್ ಆಗುತ್ತಿದೆ...',
    'retry': 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ',
    'close': 'ಮುಚ್ಚಿ',
    'or': 'ಅಥವಾ',

    // Navigation & Top bar
    'field_dashboard': 'ಕ್ಷೇತ್ರ ಡ್ಯಾಶ್‌ಬೋರ್ಡ್',
    'settings': 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು',
    'switch_to_light': 'ಲೈಟ್ ಮೋಡ್‌ಗೆ ಬದಲಾಯಿಸಿ',
    'switch_to_dark': 'ಡಾರ್ಕ್ ಮೋಡ್‌ಗೆ ಬದಲಾಯಿಸಿ',
    'log_out': 'ಲಾಗ್ ಔಟ್',
    'back': 'ಹಿಂದೆ',

    // Onboarding
    'skip': 'ಬಿಟ್ಟುಬಿಡಿ',
    'get_started': 'ಪ್ರಾರಂಭಿಸಿ',
    'next': 'ಮುಂದೆ',
    'onboarding_title_1': 'ಎಲೆಯ ಫೋಟೋ ತೆಗೆಯಿರಿ',
    'onboarding_desc_1':
        'ಹೊಲದಲ್ಲೇ ಯಾವುದೇ ಬೆಳೆಯ ಎಲೆಯ ಫೋಟೋ ತೆಗೆಯಿರಿ ಅಥವಾ ಗ್ಯಾಲರಿಯಿಂದ ಅಪ್‌ಲೋಡ್ ಮಾಡಿ.',
    'onboarding_title_2': 'ತ್ವರಿತ ರೋಗ ನಿರ್ಣಯ',
    'onboarding_desc_2':
        'ಸಸ್ಯ ರೋಗಶಾಸ್ತ್ರದ ಆಧಾರದ ಮೇಲೆ ಕೆಲವೇ ಸೆಕೆಂಡುಗಳಲ್ಲಿ ರೋಗದ ಹೆಸರು ಮತ್ತು ತೀವ್ರತೆಯ ಹಂತವನ್ನು (G0-G3) ತಿಳಿಯಿರಿ.',
    'onboarding_title_3': 'ಚಿಕಿತ್ಸಾ ಮಾರ್ಗದರ್ಶನ',
    'onboarding_desc_3':
        'ನಿರ್ದಿಷ್ಟ ಚಿಕಿತ್ಸೆ ಮತ್ತು ತಡೆಗಟ್ಟುವ ಕ್ರಮಗಳನ್ನು ಪಡೆಯಿರಿ, ಹೆಚ್ಚಿನ ಪ್ರಶ್ನೆಗಳಿಗೆ ಎಐ ಸಹಾಯಕರನ್ನು ಕೇಳಿ.',

    // Authentication
    'login_title': 'CropVision',
    'login_subtitle': 'ನಿಮ್ಮ ಬೆಳೆಗಳನ್ನು ಪರಿಶೀಲಿಸಲು ಲಾಗ್ ಇನ್ ಮಾಡಿ',
    'email': 'ಇಮೇಲ್',
    'password': 'ಪಾಸ್‌ವರ್ಡ್',
    'enter_valid_email': 'ಮಾನ್ಯ ಇಮೇಲ್ ನಮೂದಿಸಿ',
    'minimum_6_chars': 'ಕನಿಷ್ಠ 6 ಅಕ್ಷರಗಳು',
    'log_in': 'ಲಾಗ್ ಇನ್',
    'use_email_otp': 'ಇಮೇಲ್ ಒಟಿಪಿ ಬಳಸಿ',
    'continue_with_google': 'Google ನೊಂದಿಗೆ ಮುಂದುವರಿಯಿರಿ',
    'continue_with_apple': 'Apple ನೊಂದಿಗೆ ಮುಂದುವರಿಯಿರಿ',
    'dont_have_account': 'ಖಾತೆ ಇಲ್ಲವೇ? ಸೈನ್ ಅಪ್ ಮಾಡಿ',
    'create_account': 'ಖಾತೆ ರಚಿಸಿ',
    'full_name': 'ಪೂರ್ಣ ಹೆಸರು',
    'required': 'ಅಗತ್ಯವಿದೆ',
    'sign_up': 'ಸೈನ್ ಅಪ್ ಮಾಡಿ',
    'email_otp_login': 'ಇಮೇಲ್ ಒಟಿಪಿ ಲಾಗಿನ್',
    'signin_without_password': 'ಪಾಸ್‌ವರ್ಡ್ ಇಲ್ಲದೆ ಸೈನ್ ಇನ್ ಮಾಡಿ',
    'send_otp': 'ಒಟಿಪಿ ಕಳುಹಿಸಿ',
    'resend_code': 'ಮತ್ತೆ ಕಳುಹಿಸಿ',
    'otp_label': '6-ಅಂಕಿಯ ಒಟಿಪಿ',
    'verify_and_continue': 'ದೃಢೀಕರಿಸಿ ಮುಂದುವರಿಯಿರಿ',
    'enter_valid_email_dot': 'ಮಾನ್ಯ ಇಮೇಲ್ ವಿಳಾಸವನ್ನು ನಮೂದಿಸಿ.',
    'enter_6_digit_code': 'ಇಮೇಲ್‌ನಿಂದ 6-ಅಂಕಿಯ ಕೋಡ್ ನಮೂದಿಸಿ.',
    'code_sent_message': 'ದೃಢೀಕರಣ ಕೋಡ್ ನಿಮ್ಮ ಇಮೇಲ್‌ಗೆ ಕಳುಹಿಸಲಾಗಿದೆ.',
    'network_error_msg':
        'ನೆಟ್‌ವರ್ಕ್ ದೋಷ: ಸರ್ವರ್ ಸಂಪರ್ಕಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕವನ್ನು ಪರಿಶೀಲಿಸಿ.',
    'too_many_requests':
        'ಹೆಚ್ಚಿನ ವಿನಂತಿಗಳು ಬಂದಿವೆ. ದಯವಿಟ್ಟು ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಪ್ರಯತ್ನಿಸಿ.',

    // Dashboard / Home
    'scans_this_season': 'ಈ ಹಂಗಾಮಿನ ಸ್ಕ್ಯಾನ್‌ಗಳು',
    'healthy': 'ಆರೋಗ್ಯಕರ',
    'needs_attention': 'ಗಮನ ಬೇಕಾಗಿದೆ',
    'quick_actions': 'ತ್ವರಿತ ಕ್ರಿಯೆಗಳು',
    'diagnose_leaf': 'ಎಲೆಯನ್ನು ಪರೀಕ್ಷಿಸಿ',
    'diagnose_leaf_subtitle':
        'ತ್ವರಿತ ವಿಶ್ಲೇಷಣೆಗಾಗಿ ಫೋಟೋ ತೆಗೆಯಿರಿ ಅಥವಾ ಅಪ್‌ಲೋಡ್ ಮಾಡಿ',
    'history': 'ಇತಿಹಾಸ',
    'calendar': 'ಬೆಳೆ ಕ್ಯಾಲೆಂಡರ್',
    'assistant': 'ಎಐ ಸಹಾಯಕ',

    // Capture Screen
    'no_leaf_photo': 'ಇನ್ನೂ ಯಾವುದೇ ಫೋಟೋ ಇಲ್ಲ',
    'take_or_choose_photo': 'ಫೋಟೋ ತೆಗೆಯಿರಿ ಅಥವಾ ಕೆಳಗೆ ಆಯ್ಕೆಮಾಡಿ',
    'camera': 'ಕ್ಯಾಮೆರಾ',
    'upload': 'ಅಪ್‌ಲೋಡ್',
    'analyze_leaf': 'ಎಲೆಯನ್ನು ವಿಶ್ಲೇಷಿಸಿ',
    'verifying_image': 'ಚಿತ್ರವನ್ನು ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...',
    'uploading_image': 'ಚಿತ್ರವನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ...',
    'classifying_disease': 'ರೋಗವನ್ನು ವರ್ಗೀಕರಿಸಲಾಗುತ್ತಿದೆ...',
    'estimating_severity': 'ತೀವ್ರತೆಯನ್ನು ಅಂದಾಜಿಸಲಾಗುತ್ತಿದೆ...',

    // Result Screen
    'diagnosis_result': 'ರೋಗ ಪತ್ತೆ ಫಲಿತಾಂಶ',
    'verification_failed': 'ಪರಿಶೀಲನೆ ವಿಫಲವಾಗಿದೆ',
    'retake_photo': 'ಮತ್ತೆ ಫೋಟೋ ತೆಗೆಯಿರಿ',
    'crop_not_recognized': 'ಬೆಳೆ ಗುರುತಿಸಲಾಗಿಲ್ಲ',
    'crop_not_recognized_desc':
        'ಈ ಬೆಳೆ ಅಥವಾ ರೋಗವನ್ನು ಖಚಿತವಾಗಿ ಗುರುತಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಇದು ತರಬೇತಿ ಪಡೆದ ಬೆಳೆಗಳಲ್ಲಿ ಇಲ್ಲದಿರಬಹುದು.',
    'confidence': 'ನಿಖರತೆ',
    'try_another_photo': 'ಬೇರೆ ಫೋಟೋ ಪ್ರಯತ್ನಿಸಿ',
    'recommended_treatment': 'ಶಿಫಾರಸು ಮಾಡಿದ ಚಿಕಿತ್ಸೆ',
    'no_recommendation': 'ಯಾವುದೇ ಶಿಫಾರಸು ಲಭ್ಯವಿಲ್ಲ.',
    'prevention_guidance': 'ತಡೆಗಟ್ಟುವ ಮಾರ್ಗದರ್ಶನ',
    'no_prevention': 'ತಡೆಗಟ್ಟುವ ಮಾರ್ಗದರ್ಶನ ಲಭ್ಯವಿಲ್ಲ.',
    'ask_ai_about_this': 'ಇದರ ಬಗ್ಗೆ ಎಐ ಸಹಾಯಕರನ್ನು ಕೇಳಿ',
    'track_this_crop': 'ಕ್ಯಾಲೆಂಡರ್‌ನಲ್ಲಿ ಈ ಬೆಳೆಯನ್ನು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
    'track_crop_subtitle':
        'ಬೆಳವಣಿಗೆಯ ಹಂತಗಳು ಮತ್ತು ಕೊಯ್ಲಿನ ಸಮಯವನ್ನು ತಿಳಿಯಲು ನಾಟಿ ಮಾಡಿದ ದಿನಾಂಕವನ್ನು ಸೇರಿಸಿ.',
    'open_full_calendar': 'ಸಂಪೂರ್ಣ ಬೆಳೆ ಕ್ಯಾಲೆಂಡರ್ ತೆರೆಯಿರಿ',
    'crop_calendar_bullet': 'ಬೆಳೆ ಕ್ಯಾಲೆಂಡರ್ •',
    'day_since_planting': 'ನಾಟಿ ಮಾಡಿದ ದಿನಗಳು • ನಾಟಿ ದಿನಾಂಕ',
    'expected_harvest': 'ಮೊದಲ ಕೊಯ್ಲಿನ ಅಂದಾಜು ದಿನಾಂಕ:',

    // History Screen
    'diagnosis_history': 'ರೋಗ ಪತ್ತೆ ಇತಿಹಾಸ',
    'no_diagnoses_yet': 'ಇನ್ನೂ ಯಾವುದೇ ಪತ್ತೆಗಳಿಲ್ಲ',
    'unverified_image': 'ಪರಿಶೀಲಿಸದ ಚಿತ್ರ',

    // Calendar Screen
    'crop_calendar': 'ಬೆಳೆ ಕ್ಯಾಲೆಂಡರ್',
    'reminders': 'ಜ್ಞಾಪನೆಗಳು',
    'no_reminders_today': 'ಇಂದಿಗೆ ಯಾವುದೇ ಜ್ಞಾಪನೆಗಳಿಲ್ಲ',
    'add_reminder': 'ಜ್ಞಾಪನೆ ಸೇರಿಸಿ',
    'title': 'ಶೀರ್ಷಿಕೆ',
    'description_optional': 'ವಿವರಣೆ (ಐಚ್ಛಿಕ)',
    'tracked_crops': 'ಟ್ರ್ಯಾಕ್ ಮಾಡಿದ ಬೆಳೆಗಳು',
    'track_a_crop': 'ಬೆಳೆಯನ್ನು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
    'no_crops_tracked': 'ಇನ್ನೂ ಯಾವುದೇ ಬೆಳೆ ಟ್ರ್ಯಾಕ್ ಮಾಡಲಾಗಿಲ್ಲ',
    'no_growth_data': 'ಈ ಬೆಳೆಗೆ ಬೆಳವಣಿಗೆಯ ಮಾಹಿತಿ ಇಲ್ಲ',
    'crop': 'ಬೆಳೆ',
    'planted': 'ನಾಟಿ ದಿನಾಂಕ:',
    'change': 'ಬದಲಾಯಿಸಿ',
    'track': 'ಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
    'day_prefix': 'ದಿನ',
    'stage_prefix': 'ಹಂತ',
    'of_label': 'ರಲ್ಲಿ',
    'harvest_from': 'ಕೊಯ್ಲು ಪ್ರಾರಂಭ',

    // Assistant Screen
    'ai_assistant': 'ಎಐ ಸಹಾಯಕ',
    'ask_about_crops': 'ನಿಮ್ಮ ಬೆಳೆಗಳ ಬಗ್ಗೆ ನನ್ನನ್ನು ಕೇಳಿ',
    'assistant_typing': 'ಸಹಾಯಕರು ಟೈಪ್ ಮಾಡುತ್ತಿದ್ದಾರೆ…',
    'ask_hint': 'ನಿಮ್ಮ ಬೆಳೆಯ ಬಗ್ಗೆ ಕೇಳಿ...',
    'assistant_error_fallback':
        'ಸಹಾಯಕರನ್ನು ಪ್ರಸ್ತುತ ಸಂಪರ್ಕಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. ನೆಟ್‌ವರ್ಕ್ ವಿಳಂಬ ಅಥವಾ ಹೆಚ್ಚಿನ ದಟ್ಟಣೆ ಇರಬಹುದು. ದಯವಿಟ್ಟು ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
    'assistant_api_key_missing':
        'API ಕೀಲಿಯನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿಲ್ಲ. ದಯವಿಟ್ಟು GEMINI_API_KEY ಅನ್ನು ಹೊಂದಿಸಿ.',

    // Settings Screen
    'account': 'ಖಾತೆ',
    'not_signed_in': 'ಸೈನ್ ಇನ್ ಆಗಿಲ್ಲ',
    'preferences': 'ಆದ್ಯತೆಗಳು',
    'dark_mode': 'ಡಾರ್ಕ್ ಮೋಡ್',
    'using_dark_theme': 'ಡಾರ್ಕ್ ಥೀಮ್ ಬಳಸಲಾಗುತ್ತಿದೆ',
    'using_light_theme': 'ಲೈಟ್ ಥೀಮ್ ಬಳಸಲಾಗುತ್ತಿದೆ',
    'reminder_notifications': 'ಜ್ಞಾಪನೆ ಅಧಿಸೂಚನೆಗಳು',
    'reminder_notifications_subtitle':
        'ಬೆಳೆ ಕ್ಯಾಲೆಂಡರ್ ಜ್ಞಾಪನೆ ಅಧಿಸೂಚನೆಗಳನ್ನು ಪಡೆಯಿರಿ',
    'language': 'ಭಾಷೆ',
    'select_language': 'ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ',
    'data': 'ಡೇಟಾ',
    'about': 'ಕುರಿತು',
    'app_version': 'ಅಪ್ಲಿಕೇಶನ್ ಆವೃತ್ತಿ',
    'about_cropvision': 'CropVision ಕುರಿತು',
    'about_cropvision_desc':
        'ನೈಜ-ಸಮಯದ ತೀವ್ರತೆಯೊಂದಿಗೆ ಎಐ-ಚಾಲಿತ ಬೆಳೆ ರೋಗ ಪತ್ತೆ ವ್ಯವಸ್ಥೆ.',

    // Severity Stages & Indicators
    'severity_g0': 'ಆರೋಗ್ಯಕರ',
    'severity_g1': 'ಸೌಮ್ಯ ಸೋಂಕು',
    'severity_g2': 'ಮಧ್ಯಮ ಸೋಂಕು',
    'severity_g3': 'ತೀವ್ರ ಸೋಂಕು',
    'leaf_area_affected': 'ಎಲೆ ಪ್ರದೇಶ ಬಾಧಿತವಾಗಿದೆ',
    'of_leaf_area_affected': 'ಎಲೆ ಪ್ರದೇಶ ಬಾಧಿತವಾಗಿದೆ',

    // Verification Rejection Reasons
    'err_file_not_image': 'ಫೈಲ್ ಅನ್ನು ಚಿತ್ರವಾಗಿ ಓದಲು ಸಾಧ್ಯವಿಲ್ಲ.',
    'err_resolution_too_low':
        'ಚಿತ್ರದ ಗುಣಮಟ್ಟ ತುಂಬಾ ಕಡಿಮೆಯಾಗಿದೆ. ದಯವಿಟ್ಟು ಎಲೆಗೆ ಹತ್ತಿರವಾಗಿ ಫೋಟೋ ತೆಗೆಯಿರಿ.',
    'err_too_dark': 'ಚಿತ್ರ ತುಂಬಾ ಕತ್ತಲೆಯಾಗಿದೆ. ಉತ್ತಮ ಬೆಳಕಿನಲ್ಲಿ ಫೋಟೋ ತೆಗೆಯಿರಿ.',
    'err_overexposed':
        'ಚಿತ್ರದಲ್ಲಿ ಅತಿಯಾದ ಬೆಳಕಿದೆ. ನೇರ ಬೆಳಕು ಅಥವಾ ಫ್ಲ್ಯಾಶ್ ತಪ್ಪಿಸಿ.',
    'err_too_blurry':
        'ಚಿತ್ರ ತುಂಬಾ ಮಸುಕಾಗಿದೆ. ಕ್ಯಾಮೆರಾವನ್ನು ಸ್ಥಿರವಾಗಿಟ್ಟು ಫೋಕಸ್ ಮಾಡಿ.',
    'err_no_leaf_detected':
        'ಈ ಚಿತ್ರದಲ್ಲಿ ಬೆಳೆ ಎಲೆ ಪತ್ತೆಯಾಗಿಲ್ಲ. ನೇರವಾಗಿ ಎಲೆಯ ಫೋಟೋ ತೆಗೆಯಿರಿ.',
  },
};
