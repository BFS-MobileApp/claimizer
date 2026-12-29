// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Plumber & expart nearby you`
  String get intro_text_1 {
    return Intl.message(
      'Plumber & expart nearby you',
      name: 'intro_text_1',
      desc: '',
      args: [],
    );
  }

  /// `Plumber & expart nearby you`
  String get intro_text_2 {
    return Intl.message(
      'Plumber & expart nearby you',
      name: 'intro_text_2',
      desc: '',
      args: [],
    );
  }

  /// `Plumber & expart nearby you`
  String get intro_text_3 {
    return Intl.message(
      'Plumber & expart nearby you',
      name: 'intro_text_3',
      desc: '',
      args: [],
    );
  }

  /// `Plumber & expart nearby you`
  String get intro_text_4 {
    return Intl.message(
      'Plumber & expart nearby you',
      name: 'intro_text_4',
      desc: '',
      args: [],
    );
  }

  /// `An UAE company that provides entertainment solutions in line with the diverse aspirations of customers`
  String get joinText {
    return Intl.message(
      'An UAE company that provides entertainment solutions in line with the diverse aspirations of customers',
      name: 'joinText',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message('Register', name: 'register', desc: '', args: []);
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Log In`
  String get login {
    return Intl.message('Log In', name: 'login', desc: '', args: []);
  }

  /// `En`
  String get en {
    return Intl.message('En', name: 'en', desc: '', args: []);
  }

  /// `Ar`
  String get ar {
    return Intl.message('Ar', name: 'ar', desc: '', args: []);
  }

  /// `Unit Link (QR)`
  String get unitLinkQR {
    return Intl.message(
      'Unit Link (QR)',
      name: 'unitLinkQR',
      desc: '',
      args: [],
    );
  }

  /// `Paste Your Unit Link Or Scan the QR code to get Started`
  String get pasteUnitLinkOrScan {
    return Intl.message(
      'Paste Your Unit Link Or Scan the QR code to get Started',
      name: 'pasteUnitLinkOrScan',
      desc: '',
      args: [],
    );
  }

  /// `Paste`
  String get paste {
    return Intl.message('Paste', name: 'paste', desc: '', args: []);
  }

  /// `Scan`
  String get scan {
    return Intl.message('Scan', name: 'scan', desc: '', args: []);
  }

  /// `Tip : To link your flat to your account. please paste the link you received on your email below and click 'search'.`
  String get qrCodeTip {
    return Intl.message(
      'Tip : To link your flat to your account. please paste the link you received on your email below and click \'search\'.',
      name: 'qrCodeTip',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get mobileNumber {
    return Intl.message(
      'Mobile Number',
      name: 'mobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `Tenant Email`
  String get emailID {
    return Intl.message('Tenant Email', name: 'emailID', desc: '', args: []);
  }

  /// `ID Number / Trade License Number`
  String get nationalIDTradeLicense {
    return Intl.message(
      'ID Number / Trade License Number',
      name: 'nationalIDTradeLicense',
      desc: '',
      args: [],
    );
  }

  /// `Passport Number`
  String get passportNumber {
    return Intl.message(
      'Passport Number',
      name: 'passportNumber',
      desc: '',
      args: [],
    );
  }

  /// `Choose One Option To Find Your Unit`
  String get chooseOptionToFindUnit {
    return Intl.message(
      'Choose One Option To Find Your Unit',
      name: 'chooseOptionToFindUnit',
      desc: '',
      args: [],
    );
  }

  /// `check Your Internet`
  String get checkYourInternet {
    return Intl.message(
      'check Your Internet',
      name: 'checkYourInternet',
      desc: '',
      args: [],
    );
  }

  /// `Fill All Fields As In Your Tenancy Contract`
  String get fillAllFields {
    return Intl.message(
      'Fill All Fields As In Your Tenancy Contract',
      name: 'fillAllFields',
      desc: '',
      args: [],
    );
  }

  /// `Contract Number`
  String get contractNumber {
    return Intl.message(
      'Contract Number',
      name: 'contractNumber',
      desc: '',
      args: [],
    );
  }

  /// `Contract End Date`
  String get contractEndDate {
    return Intl.message(
      'Contract End Date',
      name: 'contractEndDate',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter`
  String get pleaseEnter {
    return Intl.message(
      'Please Enter',
      name: 'pleaseEnter',
      desc: '',
      args: [],
    );
  }

  /// `Required`
  String get required {
    return Intl.message('Required', name: 'required', desc: '', args: []);
  }

  /// `File size must not exceed`
  String get fileSizeExceeded {
    return Intl.message(
      'File size must not exceed',
      name: 'fileSizeExceeded',
      desc: '',
      args: [],
    );
  }

  /// `Contract Start Date`
  String get contractStartDate {
    return Intl.message(
      'Contract Start Date',
      name: 'contractStartDate',
      desc: '',
      args: [],
    );
  }

  /// `Request Failed`
  String get requestFailed {
    return Intl.message(
      'Request Failed',
      name: 'requestFailed',
      desc: '',
      args: [],
    );
  }

  /// `An Error Occurred Try Again Later`
  String get anErrorOccurredTryAgainLater {
    return Intl.message(
      'An Error Occurred Try Again Later',
      name: 'anErrorOccurredTryAgainLater',
      desc: '',
      args: [],
    );
  }

  /// `Session Timeout Please Login`
  String get sessionTimeoutPleaseLogin {
    return Intl.message(
      'Session Timeout Please Login',
      name: 'sessionTimeoutPleaseLogin',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Rate`
  String get rate {
    return Intl.message('Rate', name: 'rate', desc: '', args: []);
  }

  /// `Ok`
  String get ok {
    return Intl.message('Ok', name: 'ok', desc: '', args: []);
  }

  /// `Are Not Connected To Building`
  String get areNotConnectedToBuilding {
    return Intl.message(
      'Are Not Connected To Building',
      name: 'areNotConnectedToBuilding',
      desc: '',
      args: [],
    );
  }

  /// `My Link Request`
  String get myLinkRequest {
    return Intl.message(
      'My Link Request',
      name: 'myLinkRequest',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Rate Added`
  String get rateAdded {
    return Intl.message('Rate Added', name: 'rateAdded', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Timeline`
  String get timeline {
    return Intl.message('Timeline', name: 'timeline', desc: '', args: []);
  }

  /// `Working Hours`
  String get workingHours {
    return Intl.message(
      'Working Hours',
      name: 'workingHours',
      desc: '',
      args: [],
    );
  }

  /// `Staff`
  String get staff {
    return Intl.message('Staff', name: 'staff', desc: '', args: []);
  }

  /// `History`
  String get History {
    return Intl.message('History', name: 'History', desc: '', args: []);
  }

  /// `Welcome Back To Claimizer`
  String get welcomeBackToClimizer {
    return Intl.message(
      'Welcome Back To Claimizer',
      name: 'welcomeBackToClimizer',
      desc: '',
      args: [],
    );
  }

  /// `Thank You For Submitting Your Request`
  String get thankYouForSubmittingYourRequest {
    return Intl.message(
      'Thank You For Submitting Your Request',
      name: 'thankYouForSubmittingYourRequest',
      desc: '',
      args: [],
    );
  }

  /// `One Of Out Customer Services`
  String get OneOfOurCustomerServices {
    return Intl.message(
      'One Of Out Customer Services',
      name: 'OneOfOurCustomerServices',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Renew Dialog`
  String get confirmRenewDialog {
    return Intl.message(
      'Confirm Renew Dialog',
      name: 'confirmRenewDialog',
      desc: '',
      args: [],
    );
  }

  /// `Are Your Sure To Renew This Unit`
  String get areYouSureToRenewThisUnit {
    return Intl.message(
      'Are Your Sure To Renew This Unit',
      name: 'areYouSureToRenewThisUnit',
      desc: '',
      args: [],
    );
  }

  /// `Date Error Message`
  String get dateErrorMessage {
    return Intl.message(
      'Date Error Message',
      name: 'dateErrorMessage',
      desc: '',
      args: [],
    );
  }

  /// `Contract Query`
  String get contractQuery {
    return Intl.message(
      'Contract Query',
      name: 'contractQuery',
      desc: '',
      args: [],
    );
  }

  /// `Renew Unit`
  String get renewUnitText {
    return Intl.message(
      'Renew Unit',
      name: 'renewUnitText',
      desc: '',
      args: [],
    );
  }

  /// `My Claims`
  String get myClaims {
    return Intl.message('My Claims', name: 'myClaims', desc: '', args: []);
  }

  /// `Unit Renew Successfully`
  String get unitRenewSuccessfully {
    return Intl.message(
      'Unit Renew Successfully',
      name: 'unitRenewSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Emergency Contacts`
  String get emergencyContacts {
    return Intl.message(
      'Emergency Contacts',
      name: 'emergencyContacts',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get darkMode {
    return Intl.message('Dark Mode', name: 'darkMode', desc: '', args: []);
  }

  /// `Other Notes`
  String get requestNotes {
    return Intl.message(
      'Other Notes',
      name: 'requestNotes',
      desc: '',
      args: [],
    );
  }

  /// `Type your comments here`
  String get typeComment {
    return Intl.message(
      'Type your comments here',
      name: 'typeComment',
      desc: '',
      args: [],
    );
  }

  /// `Link Request Submitted Successfully`
  String get linkRequestSubmittedSuccessfully {
    return Intl.message(
      'Link Request Submitted Successfully',
      name: 'linkRequestSubmittedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `New Request`
  String get newRequest {
    return Intl.message('New Request', name: 'newRequest', desc: '', args: []);
  }

  /// `Continue With Apple`
  String get continueWithApple {
    return Intl.message(
      'Continue With Apple',
      name: 'continueWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Password is required`
  String get passwordisrequired {
    return Intl.message(
      'Password is required',
      name: 'passwordisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Password is too short`
  String get passwordistooshort {
    return Intl.message(
      'Password is too short',
      name: 'passwordistooshort',
      desc: '',
      args: [],
    );
  }

  /// `Password is too long`
  String get passwordIsTooLong {
    return Intl.message(
      'Password is too long',
      name: 'passwordIsTooLong',
      desc: '',
      args: [],
    );
  }

  /// `Email is required`
  String get emailisrequired {
    return Intl.message(
      'Email is required',
      name: 'emailisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Email is invalid`
  String get emailisnotvalid {
    return Intl.message(
      'Email is invalid',
      name: 'emailisnotvalid',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get rememberMe {
    return Intl.message('Remember Me', name: 'rememberMe', desc: '', args: []);
  }

  /// `Forgot Password ?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password ?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get orRegisterWith {
    return Intl.message('Or', name: 'orRegisterWith', desc: '', args: []);
  }

  /// `Don’t Have An Account ? `
  String get dontHaveAnAccount {
    return Intl.message(
      'Don’t Have An Account ? ',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Enter your Email and instructions will be sent to you!`
  String get enterYourEmailAndInstructionsWillBeSentToYou {
    return Intl.message(
      'Enter your Email and instructions will be sent to you!',
      name: 'enterYourEmailAndInstructionsWillBeSentToYou',
      desc: '',
      args: [],
    );
  }

  /// `Send Reset Link`
  String get sendRequestLink {
    return Intl.message(
      'Send Reset Link',
      name: 'sendRequestLink',
      desc: '',
      args: [],
    );
  }

  /// `Welcome To Claimizer `
  String get welcomeToClimizer {
    return Intl.message(
      'Welcome To Claimizer ',
      name: 'welcomeToClimizer',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `No Data`
  String get noData {
    return Intl.message('No Data', name: 'noData', desc: '', args: []);
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Already Have An Account ? `
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already Have An Account ? ',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Enter All Data`
  String get enterAllData {
    return Intl.message(
      'Enter All Data',
      name: 'enterAllData',
      desc: '',
      args: [],
    );
  }

  /// `Lorem ipsum is a placeholder text commonly used to demonstrate the visual.`
  String get desc1 {
    return Intl.message(
      'Lorem ipsum is a placeholder text commonly used to demonstrate the visual.',
      name: 'desc1',
      desc: '',
      args: [],
    );
  }

  /// `Lorem ipsum is a placeholder text commonly used to demonstrate the visual.`
  String get desc2 {
    return Intl.message(
      'Lorem ipsum is a placeholder text commonly used to demonstrate the visual.',
      name: 'desc2',
      desc: '',
      args: [],
    );
  }

  /// `Lorem ipsum is a placeholder text commonly used to demonstrate the visual.`
  String get desc3 {
    return Intl.message(
      'Lorem ipsum is a placeholder text commonly used to demonstrate the visual.',
      name: 'desc3',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get getStarted {
    return Intl.message('Get Started', name: 'getStarted', desc: '', args: []);
  }

  /// `Forgot Password`
  String get forgotPasswordTitle {
    return Intl.message(
      'Forgot Password',
      name: 'forgotPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Log Out`
  String get logOut {
    return Intl.message('Log Out', name: 'logOut', desc: '', args: []);
  }

  /// `Notification`
  String get notification {
    return Intl.message(
      'Notification',
      name: 'notification',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Start On`
  String get startOn {
    return Intl.message('Start On', name: 'startOn', desc: '', args: []);
  }

  /// `End On`
  String get endOn {
    return Intl.message('End On', name: 'endOn', desc: '', args: []);
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `Help`
  String get help {
    return Intl.message('Help', name: 'help', desc: '', args: []);
  }

  /// `Support`
  String get support {
    return Intl.message('Support', name: 'support', desc: '', args: []);
  }

  /// `Privacy and Policy`
  String get privacyAndPolicy {
    return Intl.message(
      'Privacy and Policy',
      name: 'privacyAndPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Choose from Gallery`
  String get chooseFromGallery {
    return Intl.message(
      'Choose from Gallery',
      name: 'chooseFromGallery',
      desc: '',
      args: [],
    );
  }

  /// `Take Photo`
  String get takePhoto {
    return Intl.message('Take Photo', name: 'takePhoto', desc: '', args: []);
  }

  /// `Your Old Password`
  String get yourOldPassword {
    return Intl.message(
      'Your Old Password',
      name: 'yourOldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Welcome`
  String get welcome {
    return Intl.message('Welcome', name: 'welcome', desc: '', args: []);
  }

  /// `Claim Management`
  String get claimManagement {
    return Intl.message(
      'Claim Management',
      name: 'claimManagement',
      desc: '',
      args: [],
    );
  }

  /// `New Claims`
  String get newClaims {
    return Intl.message('New Claims', name: 'newClaims', desc: '', args: []);
  }

  /// `All Claims`
  String get allClaims {
    return Intl.message('All Claims', name: 'allClaims', desc: '', args: []);
  }

  /// `Claims Requests`
  String get claimsRequests {
    return Intl.message(
      'Claims Requests',
      name: 'claimsRequests',
      desc: '',
      args: [],
    );
  }

  /// `Add New Claim`
  String get addNewClaim {
    return Intl.message(
      'Add New Claim',
      name: 'addNewClaim',
      desc: '',
      args: [],
    );
  }

  /// `Logged in successfully`
  String get loggedInSuccessfully {
    return Intl.message(
      'Logged in successfully',
      name: 'loggedInSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Account Created`
  String get accountCreated {
    return Intl.message(
      'Account Created',
      name: 'accountCreated',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Building`
  String get yourBuilding {
    return Intl.message('Building', name: 'yourBuilding', desc: '', args: []);
  }

  /// `Unit`
  String get yourUnit {
    return Intl.message('Unit', name: 'yourUnit', desc: '', args: []);
  }

  /// `Category`
  String get claimCategory {
    return Intl.message('Category', name: 'claimCategory', desc: '', args: []);
  }

  /// `Subcategory`
  String get claimSubCategory {
    return Intl.message(
      'Subcategory',
      name: 'claimSubCategory',
      desc: '',
      args: [],
    );
  }

  /// `Type`
  String get claimType {
    return Intl.message('Type', name: 'claimType', desc: '', args: []);
  }

  /// `Available Time`
  String get availableTime {
    return Intl.message(
      'Available Time',
      name: 'availableTime',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Claim`
  String get newClaimsDetails {
    return Intl.message(
      'Confirm New Claim',
      name: 'newClaimsDetails',
      desc: '',
      args: [],
    );
  }

  /// `New Link Request`
  String get newLinkRequest {
    return Intl.message(
      'New Link Request',
      name: 'newLinkRequest',
      desc: '',
      args: [],
    );
  }

  /// `My Units`
  String get existingUnit {
    return Intl.message('My Units', name: 'existingUnit', desc: '', args: []);
  }

  /// `Unit Link Requests`
  String get unitLinkRequest {
    return Intl.message(
      'Unit Link Requests',
      name: 'unitLinkRequest',
      desc: '',
      args: [],
    );
  }

  /// `Units`
  String get unitsProperty {
    return Intl.message('Units', name: 'unitsProperty', desc: '', args: []);
  }

  /// `QR Code`
  String get qrCode {
    return Intl.message('QR Code', name: 'qrCode', desc: '', args: []);
  }

  /// `Select Building`
  String get selectBuilding {
    return Intl.message(
      'Select Building',
      name: 'selectBuilding',
      desc: '',
      args: [],
    );
  }

  /// `Select Unit`
  String get selectUnit {
    return Intl.message('Select Unit', name: 'selectUnit', desc: '', args: []);
  }

  /// `Select Main Category`
  String get selectClaimCategory {
    return Intl.message(
      'Select Main Category',
      name: 'selectClaimCategory',
      desc: '',
      args: [],
    );
  }

  /// `Select Subcategory`
  String get selectClaimSubcategory {
    return Intl.message(
      'Select Subcategory',
      name: 'selectClaimSubcategory',
      desc: '',
      args: [],
    );
  }

  /// `Select Type`
  String get selectClaimType {
    return Intl.message(
      'Select Type',
      name: 'selectClaimType',
      desc: '',
      args: [],
    );
  }

  /// `Select Available Time`
  String get selectAvailableTime {
    return Intl.message(
      'Select Available Time',
      name: 'selectAvailableTime',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Claims`
  String get claims {
    return Intl.message('Claims', name: 'claims', desc: '', args: []);
  }

  /// `Units`
  String get units {
    return Intl.message('Units', name: 'units', desc: '', args: []);
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Unit`
  String get unitName {
    return Intl.message('Unit', name: 'unitName', desc: '', args: []);
  }

  /// `Client ID`
  String get clientId {
    return Intl.message('Client ID', name: 'clientId', desc: '', args: []);
  }

  /// `Start Date`
  String get startAt {
    return Intl.message('Start Date', name: 'startAt', desc: '', args: []);
  }

  /// `End Date`
  String get endAt {
    return Intl.message('End Date', name: 'endAt', desc: '', args: []);
  }

  /// `Claim Code: `
  String get requestCode {
    return Intl.message(
      'Claim Code: ',
      name: 'requestCode',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Confirmation &Save`
  String get confirmation {
    return Intl.message(
      'Confirmation &Save',
      name: 'confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for submitting your request. one of our customer services representatives will contact you shortly,`
  String get thankYouForSubmittingYourRequestOneOfOurCustomerservices {
    return Intl.message(
      'Thank you for submitting your request. one of our customer services representatives will contact you shortly,',
      name: 'thankYouForSubmittingYourRequestOneOfOurCustomerservices',
      desc: '',
      args: [],
    );
  }

  /// `Type complaint's details here`
  String get writeYourThoughtsHere {
    return Intl.message(
      'Type complaint\'s details here',
      name: 'writeYourThoughtsHere',
      desc: '',
      args: [],
    );
  }

  /// `Upload any files`
  String get uploadAnyFiles {
    return Intl.message(
      'Upload any files',
      name: 'uploadAnyFiles',
      desc: '',
      args: [],
    );
  }

  /// `Select Date`
  String get selectDate {
    return Intl.message('Select Date', name: 'selectDate', desc: '', args: []);
  }

  /// `Evening`
  String get evening {
    return Intl.message('Evening', name: 'evening', desc: '', args: []);
  }

  /// `Morning`
  String get morning {
    return Intl.message('Morning', name: 'morning', desc: '', args: []);
  }

  /// `- From`
  String get from {
    return Intl.message('- From', name: 'from', desc: '', args: []);
  }

  /// `Back To Home`
  String get backToHome {
    return Intl.message('Back To Home', name: 'backToHome', desc: '', args: []);
  }

  /// `Assigned Claims`
  String get assignedClaims {
    return Intl.message(
      'Assigned Claims',
      name: 'assignedClaims',
      desc: '',
      args: [],
    );
  }

  /// `Started Claims`
  String get startedClaims {
    return Intl.message(
      'Started Claims',
      name: 'startedClaims',
      desc: '',
      args: [],
    );
  }

  /// `Completed Claims`
  String get completedClaims {
    return Intl.message(
      'Completed Claims',
      name: 'completedClaims',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled Claims`
  String get cancelledClaims {
    return Intl.message(
      'Cancelled Claims',
      name: 'cancelledClaims',
      desc: '',
      args: [],
    );
  }

  /// `Closed Claims`
  String get closedClaims {
    return Intl.message(
      'Closed Claims',
      name: 'closedClaims',
      desc: '',
      args: [],
    );
  }

  /// `Claims Statistics`
  String get statisticsForYourClaims {
    return Intl.message(
      'Claims Statistics',
      name: 'statisticsForYourClaims',
      desc: '',
      args: [],
    );
  }

  /// `Quick Actions`
  String get rememberThat {
    return Intl.message(
      'Quick Actions',
      name: 'rememberThat',
      desc: '',
      args: [],
    );
  }

  /// `Please Select Status`
  String get pleaseSelectStatus {
    return Intl.message(
      'Please Select Status',
      name: 'pleaseSelectStatus',
      desc: '',
      args: [],
    );
  }

  /// `You Should Renew Contract`
  String get youNeedToRenewTheContract {
    return Intl.message(
      'You Should Renew Contract',
      name: 'youNeedToRenewTheContract',
      desc: '',
      args: [],
    );
  }

  /// `Contract Ended, You Should Renew Contract`
  String get youNeedToRenewTheContractYouNeedToRenew {
    return Intl.message(
      'Contract Ended, You Should Renew Contract',
      name: 'youNeedToRenewTheContractYouNeedToRenew',
      desc: '',
      args: [],
    );
  }

  /// `Unit Query`
  String get unitQuery {
    return Intl.message('Unit Query', name: 'unitQuery', desc: '', args: []);
  }

  /// `The unit is Booked`
  String get theUnitIsReserved {
    return Intl.message(
      'The unit is Booked',
      name: 'theUnitIsReserved',
      desc: '',
      args: [],
    );
  }

  /// `The QR code is incorrect`
  String get theQrCodeIsIncorrect {
    return Intl.message(
      'The QR code is incorrect',
      name: 'theQrCodeIsIncorrect',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get startDate {
    return Intl.message('Start Date', name: 'startDate', desc: '', args: []);
  }

  /// `End Date`
  String get endDate {
    return Intl.message('End Date', name: 'endDate', desc: '', args: []);
  }

  /// `Building`
  String get buildingName {
    return Intl.message('Building', name: 'buildingName', desc: '', args: []);
  }

  /// `Company`
  String get companyName {
    return Intl.message('Company', name: 'companyName', desc: '', args: []);
  }

  /// `Contract No`
  String get contractNo {
    return Intl.message('Contract No', name: 'contractNo', desc: '', args: []);
  }

  /// `You should select date and time`
  String get youShouldSelectDateAndTime {
    return Intl.message(
      'You should select date and time',
      name: 'youShouldSelectDateAndTime',
      desc: '',
      args: [],
    );
  }

  /// `N/A`
  String get na {
    return Intl.message('N/A', name: 'na', desc: '', args: []);
  }

  /// `Claim Details`
  String get claimDetails {
    return Intl.message(
      'Claim Details',
      name: 'claimDetails',
      desc: '',
      args: [],
    );
  }

  /// `Created At`
  String get createdAt {
    return Intl.message('Created At', name: 'createdAt', desc: '', args: []);
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `All Files`
  String get allFiles {
    return Intl.message('All Files', name: 'allFiles', desc: '', args: []);
  }

  /// `Comments`
  String get comments {
    return Intl.message('Comments', name: 'comments', desc: '', args: []);
  }

  /// `Top Updates`
  String get topUpdates {
    return Intl.message('Top Updates', name: 'topUpdates', desc: '', args: []);
  }

  /// `No Results`
  String get noResults {
    return Intl.message('No Results', name: 'noResults', desc: '', args: []);
  }

  /// `Sorry, No results.`
  String get sorryThereAreNoResultsForThisSearchPleaseTry {
    return Intl.message(
      'Sorry, No results.',
      name: 'sorryThereAreNoResultsForThisSearchPleaseTry',
      desc: '',
      args: [],
    );
  }

  /// `Priority`
  String get priority {
    return Intl.message('Priority', name: 'priority', desc: '', args: []);
  }

  /// `All Attachments`
  String get allAttachment {
    return Intl.message(
      'All Attachments',
      name: 'allAttachment',
      desc: '',
      args: [],
    );
  }

  /// `Unit Type`
  String get unitType {
    return Intl.message('Unit Type', name: 'unitType', desc: '', args: []);
  }

  /// `Company`
  String get company {
    return Intl.message('Company', name: 'company', desc: '', args: []);
  }

  /// `Comment`
  String get comment {
    return Intl.message('Comment', name: 'comment', desc: '', args: []);
  }

  /// `Reply`
  String get reply {
    return Intl.message('Reply', name: 'reply', desc: '', args: []);
  }

  /// `You Must Login`
  String get youMustLogin {
    return Intl.message(
      'You Must Login',
      name: 'youMustLogin',
      desc: '',
      args: [],
    );
  }

  /// `Personal Profile`
  String get personalProfile {
    return Intl.message(
      'Personal Profile',
      name: 'personalProfile',
      desc: '',
      args: [],
    );
  }

  /// `Email Notifications`
  String get emailNotifications {
    return Intl.message(
      'Email Notifications',
      name: 'emailNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Enable`
  String get enable {
    return Intl.message('Enable', name: 'enable', desc: '', args: []);
  }

  /// `Disable`
  String get disable {
    return Intl.message('Disable', name: 'disable', desc: '', args: []);
  }

  /// `Update secondary email`
  String get updateSecondaryEmail {
    return Intl.message(
      'Update secondary email',
      name: 'updateSecondaryEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password Changed Successfully`
  String get passwordChangedSuccessfully {
    return Intl.message(
      'Password Changed Successfully',
      name: 'passwordChangedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Profile Updated Successfully`
  String get profileUpdatedSuccessfully {
    return Intl.message(
      'Profile Updated Successfully',
      name: 'profileUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Please enter QR Code`
  String get pleaseEnterQrCode {
    return Intl.message(
      'Please enter QR Code',
      name: 'pleaseEnterQrCode',
      desc: '',
      args: [],
    );
  }

  /// `Basic Info`
  String get basicInfo {
    return Intl.message('Basic Info', name: 'basicInfo', desc: '', args: []);
  }

  /// `Update Password`
  String get updatePassword {
    return Intl.message(
      'Update Password',
      name: 'updatePassword',
      desc: '',
      args: [],
    );
  }

  /// `Contract Copy (JPG Or PDF)`
  String get uploadContractImage {
    return Intl.message(
      'Contract Copy (JPG Or PDF)',
      name: 'uploadContractImage',
      desc: '',
      args: [],
    );
  }

  /// `ID Image`
  String get uploadIdentityImage {
    return Intl.message(
      'ID Image',
      name: 'uploadIdentityImage',
      desc: '',
      args: [],
    );
  }

  /// `Name is required`
  String get nameIsRequired {
    return Intl.message(
      'Name is required',
      name: 'nameIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get saveChanges {
    return Intl.message(
      'Save Changes',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Add Comment`
  String get addComment {
    return Intl.message('Add Comment', name: 'addComment', desc: '', args: []);
  }

  /// `Comment Added`
  String get commentAdded {
    return Intl.message(
      'Comment Added',
      name: 'commentAdded',
      desc: '',
      args: [],
    );
  }

  /// `Delete Claim`
  String get deleteClaim {
    return Intl.message(
      'Delete Claim',
      name: 'deleteClaim',
      desc: '',
      args: [],
    );
  }

  /// `Claim Deleted`
  String get claimDeleted {
    return Intl.message(
      'Claim Deleted',
      name: 'claimDeleted',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get refresh {
    return Intl.message('Refresh', name: 'refresh', desc: '', args: []);
  }

  /// `No Files`
  String get noFiles {
    return Intl.message('No Files', name: 'noFiles', desc: '', args: []);
  }

  /// `Unit Code: `
  String get unitCode {
    return Intl.message('Unit Code: ', name: 'unitCode', desc: '', args: []);
  }

  /// `Close Claim`
  String get closeClaim {
    return Intl.message('Close Claim', name: 'closeClaim', desc: '', args: []);
  }

  /// `Cancel Claim`
  String get cancelClaim {
    return Intl.message(
      'Cancel Claim',
      name: 'cancelClaim',
      desc: '',
      args: [],
    );
  }

  /// `Unit Link Request Details`
  String get unitLinkRequestDetails {
    return Intl.message(
      'Unit Link Request Details',
      name: 'unitLinkRequestDetails',
      desc: '',
      args: [],
    );
  }

  /// `UnLink Unit`
  String get unlinkUnit {
    return Intl.message('UnLink Unit', name: 'unlinkUnit', desc: '', args: []);
  }

  /// `Renew`
  String get renew {
    return Intl.message('Renew', name: 'renew', desc: '', args: []);
  }

  /// `Unit UnLinked`
  String get unitRequestUnlinked {
    return Intl.message(
      'Unit UnLinked',
      name: 'unitRequestUnlinked',
      desc: '',
      args: [],
    );
  }

  /// `QR Scanner`
  String get qrScanner {
    return Intl.message('QR Scanner', name: 'qrScanner', desc: '', args: []);
  }

  /// `You should renew unit `
  String get youNeedToRenewUnit {
    return Intl.message(
      'You should renew unit ',
      name: 'youNeedToRenewUnit',
      desc: '',
      args: [],
    );
  }

  /// `Unit `
  String get unit {
    return Intl.message('Unit ', name: 'unit', desc: '', args: []);
  }

  /// `Contract ends on `
  String get contractEndsOn {
    return Intl.message(
      'Contract ends on ',
      name: 'contractEndsOn',
      desc: '',
      args: [],
    );
  }

  /// `No image selected.`
  String get noImageSelected {
    return Intl.message(
      'No image selected.',
      name: 'noImageSelected',
      desc: '',
      args: [],
    );
  }

  /// `only 4 images allowed`
  String get only4ImagesAllowed {
    return Intl.message(
      'only 4 images allowed',
      name: 'only4ImagesAllowed',
      desc: '',
      args: [],
    );
  }

  /// `National ID Copy (JPG Or PDF)`
  String get uploadYourIdentity {
    return Intl.message(
      'National ID Copy (JPG Or PDF)',
      name: 'uploadYourIdentity',
      desc: '',
      args: [],
    );
  }

  /// `Upload Contract File`
  String get uploadContractFile {
    return Intl.message(
      'Upload Contract File',
      name: 'uploadContractFile',
      desc: '',
      args: [],
    );
  }

  /// `Contract file`
  String get contractFile {
    return Intl.message(
      'Contract file',
      name: 'contractFile',
      desc: '',
      args: [],
    );
  }

  /// `ID file`
  String get identityFile {
    return Intl.message('ID file', name: 'identityFile', desc: '', args: []);
  }

  /// `Images`
  String get images {
    return Intl.message('Images', name: 'images', desc: '', args: []);
  }

  /// `Claim Closed`
  String get claimClosed {
    return Intl.message(
      'Claim Closed',
      name: 'claimClosed',
      desc: '',
      args: [],
    );
  }

  /// `Enter your notes in comment field`
  String get enterYourNotesInCommentField {
    return Intl.message(
      'Enter your notes in comment field',
      name: 'enterYourNotesInCommentField',
      desc: '',
      args: [],
    );
  }

  /// `Enter contract no and end date`
  String get enterContractNoAndEndDate {
    return Intl.message(
      'Enter contract no and end date',
      name: 'enterContractNoAndEndDate',
      desc: '',
      args: [],
    );
  }

  /// `Claim Status`
  String get claimStatus {
    return Intl.message(
      'Claim Status',
      name: 'claimStatus',
      desc: '',
      args: [],
    );
  }

  /// `Unit Status`
  String get unitStatus {
    return Intl.message('Unit Status', name: 'unitStatus', desc: '', args: []);
  }

  /// `Please enter contract end date`
  String get pleaseEnterContractEndDate {
    return Intl.message(
      'Please enter contract end date',
      name: 'pleaseEnterContractEndDate',
      desc: '',
      args: [],
    );
  }

  /// `Please enter contract number`
  String get pleaseEnterContractNumber {
    return Intl.message(
      'Please enter contract number',
      name: 'pleaseEnterContractNumber',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Renew Notes`
  String get renewNotes {
    return Intl.message('Renew Notes', name: 'renewNotes', desc: '', args: []);
  }

  /// `Request#`
  String get unitRequestCode {
    return Intl.message(
      'Request#',
      name: 'unitRequestCode',
      desc: '',
      args: [],
    );
  }

  /// `Tenant Remarks`
  String get userRemarks {
    return Intl.message(
      'Tenant Remarks',
      name: 'userRemarks',
      desc: '',
      args: [],
    );
  }

  /// `Unlink Date`
  String get unlinkDate {
    return Intl.message('Unlink Date', name: 'unlinkDate', desc: '', args: []);
  }

  /// `Unlink Reason`
  String get unlinkReason {
    return Intl.message(
      'Unlink Reason',
      name: 'unlinkReason',
      desc: '',
      args: [],
    );
  }

  /// `Enter Missing Data`
  String get enterMissingData {
    return Intl.message(
      'Enter Missing Data',
      name: 'enterMissingData',
      desc: '',
      args: [],
    );
  }

  /// `Unlink Status`
  String get unlinkStatus {
    return Intl.message(
      'Unlink Status',
      name: 'unlinkStatus',
      desc: '',
      args: [],
    );
  }

  /// `Finished`
  String get finished {
    return Intl.message('Finished', name: 'finished', desc: '', args: []);
  }

  /// `Terminated`
  String get terminated {
    return Intl.message('Terminated', name: 'terminated', desc: '', args: []);
  }

  /// `Canceled`
  String get canceled {
    return Intl.message('Canceled', name: 'canceled', desc: '', args: []);
  }

  /// `You reach to last page`
  String get youReachToLastPage {
    return Intl.message(
      'You reach to last page',
      name: 'youReachToLastPage',
      desc: '',
      args: [],
    );
  }

  /// `NO DETAILS OF CLAIM FOUND`
  String get noClaimFound {
    return Intl.message(
      'NO DETAILS OF CLAIM FOUND',
      name: 'noClaimFound',
      desc: '',
      args: [],
    );
  }

  /// `Previous Page`
  String get previousPage {
    return Intl.message(
      'Previous Page',
      name: 'previousPage',
      desc: '',
      args: [],
    );
  }

  /// `Next Page`
  String get nextPage {
    return Intl.message('Next Page', name: 'nextPage', desc: '', args: []);
  }

  /// `Are you sure to close claim?`
  String get areYouSureToCloseClaim {
    return Intl.message(
      'Are you sure to close claim?',
      name: 'areYouSureToCloseClaim',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure to close this Claim ?`
  String get areYouSureToCloseThisClaim {
    return Intl.message(
      'Are you sure to close this Claim ?',
      name: 'areYouSureToCloseThisClaim',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure to cancel this Claim ?`
  String get areYouSureToCancelThisClaim {
    return Intl.message(
      'Are you sure to cancel this Claim ?',
      name: 'areYouSureToCancelThisClaim',
      desc: '',
      args: [],
    );
  }

  /// `From Gallery`
  String get fromGallery {
    return Intl.message(
      'From Gallery',
      name: 'fromGallery',
      desc: '',
      args: [],
    );
  }

  /// `Upload image from`
  String get uploadImageFrom {
    return Intl.message(
      'Upload image from',
      name: 'uploadImageFrom',
      desc: '',
      args: [],
    );
  }

  /// `description required`
  String get descriptionRequired {
    return Intl.message(
      'description required',
      name: 'descriptionRequired',
      desc: '',
      args: [],
    );
  }

  /// `Back again to close app`
  String get backAgainToCloseApp {
    return Intl.message(
      'Back again to close app',
      name: 'backAgainToCloseApp',
      desc: '',
      args: [],
    );
  }

  /// `Sending...`
  String get sending {
    return Intl.message('Sending...', name: 'sending', desc: '', args: []);
  }

  /// `Images & Documents`
  String get imagesAndDocuments {
    return Intl.message(
      'Images & Documents',
      name: 'imagesAndDocuments',
      desc: '',
      args: [],
    );
  }

  /// `Tap to upload`
  String get tapToUpload {
    return Intl.message(
      'Tap to upload',
      name: 'tapToUpload',
      desc: '',
      args: [],
    );
  }

  /// `JPG, JPEG, PNG, or PDF up to 5 MB`
  String get uploadFormatsHint {
    return Intl.message(
      'JPG, JPEG, PNG, or PDF up to 5 MB',
      name: 'uploadFormatsHint',
      desc: '',
      args: [],
    );
  }

  /// `Pick Image`
  String get pickImage {
    return Intl.message('Pick Image', name: 'pickImage', desc: '', args: []);
  }

  /// `Choose File`
  String get chooseFile {
    return Intl.message('Choose File', name: 'chooseFile', desc: '', args: []);
  }

  /// `Take Photo`
  String get takePhotoCamera {
    return Intl.message(
      'Take Photo',
      name: 'takePhotoCamera',
      desc: '',
      args: [],
    );
  }

  /// `Only JPG, JPEG, PNG or PDF files are allowed`
  String get unsupportedFileType {
    return Intl.message(
      'Only JPG, JPEG, PNG or PDF files are allowed',
      name: 'unsupportedFileType',
      desc: '',
      args: [],
    );
  }

  /// `File is larger than 5 MB`
  String get fileTooLarge {
    return Intl.message(
      'File is larger than 5 MB',
      name: 'fileTooLarge',
      desc: '',
      args: [],
    );
  }

  /// `Claim Update`
  String get claimUpdate {
    return Intl.message(
      'Claim Update',
      name: 'claimUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Enter your update here`
  String get enterYourUpdateHere {
    return Intl.message(
      'Enter your update here',
      name: 'enterYourUpdateHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter your Unlink Reason Here`
  String get enterUnlinkReasonHere {
    return Intl.message(
      'Enter your Unlink Reason Here',
      name: 'enterUnlinkReasonHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter Contract No Here`
  String get enterContractNoHere {
    return Intl.message(
      'Enter Contract No Here',
      name: 'enterContractNoHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter your Renew Notes Here`
  String get enterRenewNotesHere {
    return Intl.message(
      'Enter your Renew Notes Here',
      name: 'enterRenewNotesHere',
      desc: '',
      args: [],
    );
  }

  /// `Contract Copy`
  String get contractCopy {
    return Intl.message(
      'Contract Copy',
      name: 'contractCopy',
      desc: '',
      args: [],
    );
  }

  /// `ID Image`
  String get idImage {
    return Intl.message('ID Image', name: 'idImage', desc: '', args: []);
  }

  /// `Cancel This Claim?`
  String get cancelThisClaim {
    return Intl.message(
      'Cancel This Claim?',
      name: 'cancelThisClaim',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to cancel this claim? This action cannot be undone.`
  String get cancelClaimWarning {
    return Intl.message(
      'Are you sure you want to cancel this claim? This action cannot be undone.',
      name: 'cancelClaimWarning',
      desc: '',
      args: [],
    );
  }

  /// `Close This Claim?`
  String get closeThisClaim {
    return Intl.message(
      'Close This Claim?',
      name: 'closeThisClaim',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to close this claim? This action cannot be undone.`
  String get closeClaimWarning {
    return Intl.message(
      'Are you sure you want to close this claim? This action cannot be undone.',
      name: 'closeClaimWarning',
      desc: '',
      args: [],
    );
  }

  /// `Rate Our Service`
  String get rateOurService {
    return Intl.message(
      'Rate Our Service',
      name: 'rateOurService',
      desc: '',
      args: [],
    );
  }

  /// `How Would You Rate Our Service?`
  String get howWouldYouRateOurService {
    return Intl.message(
      'How Would You Rate Our Service?',
      name: 'howWouldYouRateOurService',
      desc: '',
      args: [],
    );
  }

  /// `Feedback`
  String get feedback {
    return Intl.message('Feedback', name: 'feedback', desc: '', args: []);
  }

  /// `write your feedback here`
  String get writeYourFeedbackHere {
    return Intl.message(
      'write your feedback here',
      name: 'writeYourFeedbackHere',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Please select a rating`
  String get pleaseSelectRating {
    return Intl.message(
      'Please select a rating',
      name: 'pleaseSelectRating',
      desc: '',
      args: [],
    );
  }

  /// `Rating`
  String get rating {
    return Intl.message('Rating', name: 'rating', desc: '', args: []);
  }

  /// `My Rating`
  String get myRating {
    return Intl.message('My Rating', name: 'myRating', desc: '', args: []);
  }

  /// `My Feedback`
  String get myFeedback {
    return Intl.message('My Feedback', name: 'myFeedback', desc: '', args: []);
  }

  /// `Paste Your QR Code / Unit Link Here`
  String get pasteQrCodeHere {
    return Intl.message(
      'Paste Your QR Code / Unit Link Here',
      name: 'pasteQrCodeHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter Your Mobile Number Here`
  String get enterYourMobileHere {
    return Intl.message(
      'Enter Your Mobile Number Here',
      name: 'enterYourMobileHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter Your Email Here`
  String get enterYourEmailHere {
    return Intl.message(
      'Enter Your Email Here',
      name: 'enterYourEmailHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter Your National ID / Trade License Here`
  String get enterYourNationalIdHere {
    return Intl.message(
      'Enter Your National ID / Trade License Here',
      name: 'enterYourNationalIdHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter Your Passport Number Here`
  String get enterYourPassportHere {
    return Intl.message(
      'Enter Your Passport Number Here',
      name: 'enterYourPassportHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter Your Contract Number Here`
  String get enterContractNumberHere {
    return Intl.message(
      'Enter Your Contract Number Here',
      name: 'enterContractNumberHere',
      desc: '',
      args: [],
    );
  }

  /// `Enter Contract Start Date`
  String get enterContractStartDateHere {
    return Intl.message(
      'Enter Contract Start Date',
      name: 'enterContractStartDateHere',
      desc: '',
      args: [],
    );
  }

  /// `Add Your Unit`
  String get addYourUnit {
    return Intl.message(
      'Add Your Unit',
      name: 'addYourUnit',
      desc: '',
      args: [],
    );
  }

  /// `Link Requests`
  String get linkRequests {
    return Intl.message(
      'Link Requests',
      name: 'linkRequests',
      desc: '',
      args: [],
    );
  }

  /// `My Units`
  String get myUnits {
    return Intl.message('My Units', name: 'myUnits', desc: '', args: []);
  }

  /// `Create New Claim`
  String get createNewClaim {
    return Intl.message(
      'Create New Claim',
      name: 'createNewClaim',
      desc: '',
      args: [],
    );
  }

  /// `Add New Unit`
  String get createNewLinkRequest {
    return Intl.message(
      'Add New Unit',
      name: 'createNewLinkRequest',
      desc: '',
      args: [],
    );
  }

  /// `Claim#`
  String get claimNumber {
    return Intl.message('Claim#', name: 'claimNumber', desc: '', args: []);
  }

  /// `Welcome to Claimizer!`
  String get welcomeToClaimizer {
    return Intl.message(
      'Welcome to Claimizer!',
      name: 'welcomeToClaimizer',
      desc: '',
      args: [],
    );
  }

  /// `You’re signed in with a temporary password. To get started, please complete your profile, verify your email, and set a secure new password below.`
  String get tempUserSubtitle {
    return Intl.message(
      'You’re signed in with a temporary password. To get started, please complete your profile, verify your email, and set a secure new password below.',
      name: 'tempUserSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Use another Email`
  String get useAnotherEmail {
    return Intl.message(
      'Use another Email',
      name: 'useAnotherEmail',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Email`
  String get confirmEmail {
    return Intl.message(
      'Confirm Email',
      name: 'confirmEmail',
      desc: '',
      args: [],
    );
  }

  /// `Mobile`
  String get mobile {
    return Intl.message('Mobile', name: 'mobile', desc: '', args: []);
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password Confirmation`
  String get newPasswordConfirmation {
    return Intl.message(
      'New Password Confirmation',
      name: 'newPasswordConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Important: Please keep your new password safe. You’ll use it along with your email for all future logins.`
  String get keepPasswordSafeNotice {
    return Intl.message(
      'Important: Please keep your new password safe. You’ll use it along with your email for all future logins.',
      name: 'keepPasswordSafeNotice',
      desc: '',
      args: [],
    );
  }

  /// `CONTINUE`
  String get continueText {
    return Intl.message('CONTINUE', name: 'continueText', desc: '', args: []);
  }

  /// `Emails do not match`
  String get emailsDoNotMatch {
    return Intl.message(
      'Emails do not match',
      name: 'emailsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDoNotMatch {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters and include letters and numbers`
  String get passwordStrengthRule {
    return Intl.message(
      'Password must be at least 8 characters and include letters and numbers',
      name: 'passwordStrengthRule',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get fieldRequired {
    return Intl.message(
      'This field is required',
      name: 'fieldRequired',
      desc: '',
      args: [],
    );
  }

  /// `Claimizer`
  String get appTitle {
    return Intl.message('Claimizer', name: 'appTitle', desc: '', args: []);
  }

  /// `In Partnership With`
  String get inPartnershipWith {
    return Intl.message(
      'In Partnership With',
      name: 'inPartnershipWith',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get fromLabel {
    return Intl.message('From', name: 'fromLabel', desc: '', args: []);
  }

  /// `Be Falcon Solutions`
  String get beFalconSolutions {
    return Intl.message(
      'Be Falcon Solutions',
      name: 'beFalconSolutions',
      desc: '',
      args: [],
    );
  }

  /// `Version`
  String get versionLabel {
    return Intl.message('Version', name: 'versionLabel', desc: '', args: []);
  }

  /// `Email or username`
  String get emailOrUsername {
    return Intl.message(
      'Email or username',
      name: 'emailOrUsername',
      desc: '',
      args: [],
    );
  }

  /// `This user does not exist`
  String get userNotFound {
    return Intl.message(
      'This user does not exist',
      name: 'userNotFound',
      desc: '',
      args: [],
    );
  }

  /// `The password is incorrect`
  String get wrongPassword {
    return Intl.message(
      'The password is incorrect',
      name: 'wrongPassword',
      desc: '',
      args: [],
    );
  }

  /// `This account is already activated. Please log in with your email.`
  String get accountAlreadyActivated {
    return Intl.message(
      'This account is already activated. Please log in with your email.',
      name: 'accountAlreadyActivated',
      desc: '',
      args: [],
    );
  }

  /// `Use Another Email`
  String get useAnotherEmailTitle {
    return Intl.message(
      'Use Another Email',
      name: 'useAnotherEmailTitle',
      desc: '',
      args: [],
    );
  }

  /// `Enter your new email`
  String get enterNewEmail {
    return Intl.message(
      'Enter your new email',
      name: 'enterNewEmail',
      desc: '',
      args: [],
    );
  }

  /// `Send Verification Code`
  String get sendVerificationCode {
    return Intl.message(
      'Send Verification Code',
      name: 'sendVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `A verification email has been sent to {email}. Once you verify it, you can use this email.`
  String verificationSentNotice(Object email) {
    return Intl.message(
      'A verification email has been sent to $email. Once you verify it, you can use this email.',
      name: 'verificationSentNotice',
      desc: '',
      args: [email],
    );
  }

  /// `Your account is already activated. Please log in with your email and new password, not the temporary username.`
  String get loginWithEmailNotTemp {
    return Intl.message(
      'Your account is already activated. Please log in with your email and new password, not the temporary username.',
      name: 'loginWithEmailNotTemp',
      desc: '',
      args: [],
    );
  }

  /// `Please verify your email first. Check your inbox for the verification email, then press Continue again.`
  String get pleaseVerifyEmail {
    return Intl.message(
      'Please verify your email first. Check your inbox for the verification email, then press Continue again.',
      name: 'pleaseVerifyEmail',
      desc: '',
      args: [],
    );
  }

  /// `This is a staff account and cannot be used in the tenant app.`
  String get staffAccountCannotLogin {
    return Intl.message(
      'This is a staff account and cannot be used in the tenant app.',
      name: 'staffAccountCannotLogin',
      desc: '',
      args: [],
    );
  }

  /// `Email or username is required`
  String get emailOrUsernameRequired {
    return Intl.message(
      'Email or username is required',
      name: 'emailOrUsernameRequired',
      desc: '',
      args: [],
    );
  }

  /// `No Data Available`
  String get noDataAvailable {
    return Intl.message(
      'No Data Available',
      name: 'noDataAvailable',
      desc: '',
      args: [],
    );
  }

  /// `At least 8 characters`
  String get pwRuleLength {
    return Intl.message(
      'At least 8 characters',
      name: 'pwRuleLength',
      desc: '',
      args: [],
    );
  }

  /// `Contains one lowercase letter`
  String get pwRuleLower {
    return Intl.message(
      'Contains one lowercase letter',
      name: 'pwRuleLower',
      desc: '',
      args: [],
    );
  }

  /// `Contains one uppercase letter`
  String get pwRuleUpper {
    return Intl.message(
      'Contains one uppercase letter',
      name: 'pwRuleUpper',
      desc: '',
      args: [],
    );
  }

  /// `Contains one number`
  String get pwRuleNumber {
    return Intl.message(
      'Contains one number',
      name: 'pwRuleNumber',
      desc: '',
      args: [],
    );
  }

  /// `Contains one special character (@, #, $, %, etc.)`
  String get pwRuleSpecial {
    return Intl.message(
      'Contains one special character (@, #, \$, %, etc.)',
      name: 'pwRuleSpecial',
      desc: '',
      args: [],
    );
  }

  /// `Passwords match`
  String get passwordsMatch {
    return Intl.message(
      'Passwords match',
      name: 'passwordsMatch',
      desc: '',
      args: [],
    );
  }

  /// `Password doesn't meet all the rules below`
  String get passwordNotStrong {
    return Intl.message(
      'Password doesn\'t meet all the rules below',
      name: 'passwordNotStrong',
      desc: '',
      args: [],
    );
  }

  /// `Verify Your Email`
  String get verifyYourEmail {
    return Intl.message(
      'Verify Your Email',
      name: 'verifyYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Enter the verification code we sent to {email}`
  String enterCodeSentTo(Object email) {
    return Intl.message(
      'Enter the verification code we sent to $email',
      name: 'enterCodeSentTo',
      desc: '',
      args: [email],
    );
  }

  /// `Enter the verification code`
  String get enterVerificationCode {
    return Intl.message(
      'Enter the verification code',
      name: 'enterVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get verify {
    return Intl.message('Verify', name: 'verify', desc: '', args: []);
  }

  /// `Resend Code`
  String get resendCode {
    return Intl.message('Resend Code', name: 'resendCode', desc: '', args: []);
  }

  /// `A new code has been sent`
  String get codeResent {
    return Intl.message(
      'A new code has been sent',
      name: 'codeResent',
      desc: '',
      args: [],
    );
  }

  /// `Email verified successfully`
  String get emailVerified {
    return Intl.message(
      'Email verified successfully',
      name: 'emailVerified',
      desc: '',
      args: [],
    );
  }

  /// `This code has expired. Tap Resend Code to get a new one.`
  String get codeExpired {
    return Intl.message(
      'This code has expired. Tap Resend Code to get a new one.',
      name: 'codeExpired',
      desc: '',
      args: [],
    );
  }

  /// `The code is incorrect. Please check it and try again.`
  String get invalidCode {
    return Intl.message(
      'The code is incorrect. Please check it and try again.',
      name: 'invalidCode',
      desc: '',
      args: [],
    );
  }

  /// `Continue With Google`
  String get continueWithGoogle {
    return Intl.message(
      'Continue With Google',
      name: 'continueWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 5 characters.`
  String get passwordMinLength5 {
    return Intl.message(
      'Password must be at least 5 characters.',
      name: 'passwordMinLength5',
      desc: '',
      args: [],
    );
  }

  /// `Could not open this PDF. Check your internet connection and try again.`
  String get pdfOpenFailed {
    return Intl.message(
      'Could not open this PDF. Check your internet connection and try again.',
      name: 'pdfOpenFailed',
      desc: '',
      args: [],
    );
  }

  /// `Try Again`
  String get tryAgain {
    return Intl.message('Try Again', name: 'tryAgain', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
