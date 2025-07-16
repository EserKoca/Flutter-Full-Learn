import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isCelsius = true;

  @override
  Widget build(BuildContext context) {
    // iPhone screen dimensions for responsive design
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    
    // Figma reference: 375x812px iPhone
    double designWidth = 375.0;
    double designHeight = 812.0;
    
    // Responsive scaling
    double scaleW = screenWidth / designWidth;
    double scaleH = screenHeight / designHeight;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFFFF), // Beyaz
              Color(0xFFFEEAC1), // Açık krem/sarı
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom AppBar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0 * scaleW, vertical: 16.0 * scaleH),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: EdgeInsets.all(8 * scaleW),
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.black87,
                          size: 20 * scaleW,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Settings',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24 * scaleW,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    SizedBox(width: 36 * scaleW), // Balance the back button
                  ],
                ),
              ),
              
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0 * scaleW),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8 * scaleH),
                      
                      // Plan Card
                      Center(
                        child: Container(
                          width: 329 * scaleW,
                          height: 85 * scaleH,
                          padding: EdgeInsets.all(16 * scaleW),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xFFF24323),
                                Color(0xFFF9A406),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16 * scaleW),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF810404).withValues(alpha: 0.25),
                                blurRadius: 9 * scaleW,
                                offset: Offset(0, 6 * scaleH),
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40 * scaleW,
                                height: 40 * scaleH,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    'assets/icons/Tanning.svg',
                                    width: 40 * scaleW,
                                    height: 40 * scaleH,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              SizedBox(width: 12 * scaleW),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Tanning Pro',
                                      style: TextStyle(
                                        fontSize: 18 * scaleW,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(height: 1 * scaleH),
                                    Text(
                                      'Current Plan',
                                      style: TextStyle(
                                        fontSize: 12 * scaleW,
                                        color: Colors.white.withValues(alpha: 0.8),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 32 * scaleH),
                      
                      // App Settings Title
                      Text(
                        'App Settings',
                        style: TextStyle(
                          fontSize: 24 * scaleW,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      
                      SizedBox(height: 20 * scaleH),
                      
                      // Settings List
                      Center(
                        child: SizedBox(
                          width: 329 * scaleW,
                          child: Column(
                            children: [
                              _buildSettingItem(
                                'Temperature Units',
                                svgIcon: 'assets/icons/temperature.svg',
                                iconWidth: 16,
                                iconHeight: 19,
                                scaleW: scaleW,
                                scaleH: scaleH,
                                trailing: Text(
                                  isCelsius ? '°C' : '°F',
                                  style: TextStyle(
                                    fontSize: 16 * scaleW,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                onTap: () => _showTemperatureModal(),
                              ),
                              SizedBox(height: 10 * scaleH),
                              _buildSettingItem(
                                'Contact us', 
                                svgIcon: 'assets/icons/contact.svg',
                                iconWidth: 18, 
                                iconHeight: 14,
                                scaleW: scaleW, 
                                scaleH: scaleH,
                              ),
                              SizedBox(height: 10 * scaleH),
                              _buildSettingItem(
                                'Feature Requests', 
                                svgIcon: 'assets/icons/Vector3.svg',
                                iconWidth: 20, 
                                iconHeight: 20,
                                scaleW: scaleW, 
                                scaleH: scaleH,
                              ),
                              SizedBox(height: 10 * scaleH),
                              _buildSettingItem(
                                'Terms of use', 
                                svgIcon: 'assets/icons/terms.svg',
                                iconWidth: 15, 
                                iconHeight: 18,
                                scaleW: scaleW, 
                                scaleH: scaleH,
                              ),
                              SizedBox(height: 10 * scaleH),
                              _buildSettingItem(
                                'Privacy policy', 
                                svgIcon: 'assets/icons/privacy.svg',
                                iconWidth: 18, 
                                iconHeight: 20,
                                scaleW: scaleW, 
                                scaleH: scaleH,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // Spacer to push version to bottom
                      Spacer(),
                      
                      // Version Text - Standard Bottom Center
                      Center(
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 24 * scaleH),
                          child: Text(
                            'Tanning v.1.0.0',
                            style: TextStyle(
                              fontSize: 14 * scaleW,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem(String title, {VoidCallback? onTap, Widget? trailing, String? svgIcon, IconData? icon, double? iconWidth, double? iconHeight, required double scaleW, required double scaleH}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 329 * scaleW,
        height: 57 * scaleH,
        padding: EdgeInsets.symmetric(horizontal: 20 * scaleW, vertical: 18 * scaleH),
        decoration: BoxDecoration(
          color: Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(16 * scaleW),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF000000).withValues(alpha: 0.04),
              blurRadius: 4 * scaleW,
              offset: Offset(0, 1 * scaleH),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              width: (iconWidth ?? 16) * scaleW,
              height: (iconHeight ?? 19) * scaleH,
              child: svgIcon != null 
                ? SvgPicture.asset(
                    svgIcon,
                    width: (iconWidth ?? 16) * scaleW,
                    height: (iconHeight ?? 19) * scaleH,
                    colorFilter: ColorFilter.mode(
                      Color(0xFFFF6B35),
                      BlendMode.srcIn,
                    ),
                  )
                : Icon(
                    icon ?? Icons.help_outline,
                    size: (iconWidth ?? 16) * scaleW,
                    color: Color(0xFFFF6B35),
                  ),
            ),
            SizedBox(width: 25 * scaleW),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15 * scaleW,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF21201D),
                  letterSpacing: 0.3 * scaleW, // 2% of 15px
                  height: 1.0, // 100% line height
                ),
              ),
            ),
            if (trailing != null) ...[
              trailing,
              SizedBox(width: 12 * scaleW),
            ],
            Icon(
              Icons.chevron_right,
              size: 20 * scaleW,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  void _showTemperatureModal() {
    // Get screen dimensions for responsive design
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double designWidth = 375.0;
    double designHeight = 812.0;
    double scaleW = screenWidth / designWidth;
    double scaleH = screenHeight / designHeight;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20 * scaleW),
              topRight: Radius.circular(20 * scaleW),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: Offset(0, -10),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              20 * scaleW, 
              20 * scaleH, 
              20 * scaleW, 
              20 * scaleH + MediaQuery.of(context).padding.bottom
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  width: 36 * scaleW,
                  height: 3 * scaleH,
                  margin: EdgeInsets.only(bottom: 16 * scaleH),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2 * scaleW),
                  ),
                ),
                Text(
                  'Switch Temperature Unit?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18 * scaleW,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 12 * scaleH),
                Text(
                  isCelsius 
                    ? 'You\'re about to switch from Celsius to Fahrenheit. Would you like to proceed?'
                    : 'You\'re about to switch from Fahrenheit to Celsius. Would you like to proceed?',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 14 * scaleW,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey[600],
                    height: 1.4,
                    letterSpacing: 0,
                  ),
                ),
                SizedBox(height: 24 * scaleH),
                Row(
                  children: [
                                          Expanded(
                        child: Container(
                          height: 44 * scaleH,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(22 * scaleW),
                          ),
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(22 * scaleW),
                              ),
                              overlayColor: Colors.white.withValues(alpha: 0.1),
                            ),
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                fontSize: 15 * scaleW,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10 * scaleW),
                      Expanded(
                        child: Container(
                          height: 44 * scaleH,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xFFF24323),
                                Color(0xFFF9A406),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(22 * scaleW),
                          ),
                          child: TextButton(
                            onPressed: () {
                              setState(() {
                                isCelsius = !isCelsius;
                              });
                              Navigator.pop(context);
                            },
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(22 * scaleW),
                              ),
                            ),
                            child: Text(
                              'Switch',
                              style: TextStyle(
                                fontSize: 15 * scaleW,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
} 