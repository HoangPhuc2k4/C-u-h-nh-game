// main.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const GameSettingsApp());
}

class GameSettingsApp extends StatefulWidget {
  const GameSettingsApp({super.key});

  @override
  State<GameSettingsApp> createState() => _GameSettingsAppState();
}

class _GameSettingsAppState extends State<GameSettingsApp> {
  // --- DỮ LIỆU NGÔN NGỮ ---
  final Map<String, Map<String, String>> _localizedValues = {
    'Tiếng Việt': {
      'app_title': 'Cấu hình trò chơi',
      'sec_system': 'Hệ thống trò chơi',
      'sound_title': 'Âm thanh tổng',
      'sound_sub': 'Bật/tắt toàn bộ âm thanh',
      'volume_title': 'Âm lượng nền',
      'save_title': 'Tự động lưu',
      'save_sub': 'Tự động lưu tiến trình sau mỗi màn',
      'sec_personal': 'Cá nhân hóa',
      'dark_mode': 'Chế độ ban đêm',
      'dark_mode_sub': 'Giao diện tối giúp bảo vệ mắt',
      'lang_title': 'Ngôn ngữ',
      'lang_sub': 'Chọn ngôn ngữ hiển thị',
      'sec_other': 'Khác',
      'highscore': 'Điểm cao nhất',
      'highscore_sub': 'Kỷ lục hiện tại của bạn',
      'reset_title': 'Xóa dữ liệu',
      'reset_sub': 'Chơi lại từ đầu (Không thể hoàn tác)',
      'version': 'Phiên bản',
      'dialog_title': 'Xác nhận',
      'dialog_content': 'Bạn chắc chắn muốn xóa dữ liệu chứ?',
      'btn_cancel': 'Hủy',
      'btn_delete': 'Xóa',
      'msg_deleted': 'Đã khôi phục cài đặt gốc!',
    },
    'English': {
      'app_title': 'Game Settings',
      'sec_system': 'System Settings',
      'sound_title': 'Master Sound',
      'sound_sub': 'Enable/Disable all sounds',
      'volume_title': 'Background Volume',
      'save_title': 'Auto Save',
      'save_sub': 'Automatically save after each level',
      'sec_personal': 'Personalization',
      'dark_mode': 'Dark Mode',
      'dark_mode_sub': 'Dark theme to protect your eyes',
      'lang_title': 'Language',
      'lang_sub': 'Select display language',
      'sec_other': 'Others',
      'highscore': 'High Score',
      'highscore_sub': 'Your current record',
      'reset_title': 'Reset Data',
      'reset_sub': 'Start over (Cannot be undone)',
      'version': 'Version',
      'dialog_title': 'Confirm',
      'dialog_content': 'Are you sure you want to delete the data?',
      'btn_cancel': 'Cancel',
      'btn_delete': 'Delete',
      'msg_deleted': 'All settings have been reset!',
    },
    '日本語': {
      'app_title': 'ゲーム設定',
      'sec_system': 'システム設定',
      'sound_title': 'マスターサウンド',
      'sound_sub': 'すべてのサウンドを有効/無効にする',
      'volume_title': '音量',
      'save_title': 'オートセーブ',
      'save_sub': '各レベルの後に自動的に保存する',
      'sec_personal': 'パーソナライズ',
      'dark_mode': 'ダークモード',
      'dark_mode_sub': '目を保護するためのダークテーマ',
      'lang_title': '言語',
      'lang_sub': '表示言語を選択',
      'sec_other': 'その他',
      'highscore': 'ハイスコア',
      'highscore_sub': '現在の記録',
      'reset_title': 'データをリセット',
      'reset_sub': '最初からやり直す（元に戻せません）',
      'version': 'バージョン',
      'dialog_title': '確認',
      'dialog_content': 'データを削除してもよろしいですか？',
      'btn_cancel': 'キャンセル',
      'btn_delete': '削除',
      'msg_deleted': 'すべての設定がリセットされました！',
    },
  };

  String t(String key) => _localizedValues[_selectedLanguage]?[key] ?? key;

  // --- TRẠNG THÁI ---
  bool _soundOn = true;
  bool _autoSaveOn = true;
  double _volume = 65.0;
  bool _darkModeOn = false;
  String _selectedLanguage = 'Tiếng Việt';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _soundOn = prefs.getBool('soundOn') ?? true;
      _autoSaveOn = prefs.getBool('autoSaveOn') ?? true;
      _volume = prefs.getDouble('volume') ?? 65.0;
      _darkModeOn = prefs.getBool('darkModeOn') ?? false;
      _selectedLanguage = prefs.getString('language') ?? 'Tiếng Việt';
    });
  }

  Future<void> _saveSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) await prefs.setBool(key, value);
    else if (value is double) await prefs.setDouble(key, value);
    else if (value is String) await prefs.setString(key, value);
  }

  // --- HỘP THOẠI XÁC NHẬN XÓA ---
  void _showResetConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: _darkModeOn ? const Color(0xFF2C2C2C) : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            t('dialog_title'),
            style: TextStyle(fontWeight: FontWeight.bold, color: _darkModeOn ? Colors.white : Colors.black87),
          ),
          content: Text(
            t('dialog_content'),
            style: TextStyle(color: _darkModeOn ? Colors.white70 : Colors.black87),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(t('btn_cancel'), style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () async {
                Navigator.of(context).pop();
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();
                setState(() {
                  _soundOn = true;
                  _autoSaveOn = true;
                  _volume = 65.0;
                  _darkModeOn = false;
                  _selectedLanguage = 'Tiếng Việt';
                });
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(t('msg_deleted')), backgroundColor: Colors.green, behavior: SnackBarBehavior.floating),
                  );
                }
              },
              child: Text(t('btn_delete')),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color bgColor = _darkModeOn ? const Color(0xFF121212) : const Color(0xFFF4F4F4);

    return MaterialApp(
      title: 'Game Settings',
      debugShowCheckedModeBanner: false,
      themeMode: _darkModeOn ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: bgColor,
        textTheme: GoogleFonts.notoSansTextTheme(),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgColor,
        textTheme: GoogleFonts.notoSansTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text(t('app_title'), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          centerTitle: true,
          backgroundColor: _darkModeOn ? const Color(0xFF1F1F1F) : Colors.blueAccent,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(t('sec_system')),
              _buildModernSettingsCard(
                icon: Icons.volume_up_rounded,
                iconColor: Colors.blue,
                title: t('sound_title'),
                subtitle: t('sound_sub'),
                trailing: Switch(value: _soundOn, onChanged: (val) { setState(() => _soundOn = val); _saveSetting('soundOn', val); }),
              ),
              const SizedBox(height: 12),
              _buildVolumeCard(),
              const SizedBox(height: 12),
              _buildModernSettingsCard(
                icon: Icons.save_rounded,
                iconColor: Colors.green,
                title: t('save_title'),
                subtitle: t('save_sub'),
                trailing: Switch(value: _autoSaveOn, onChanged: (val) { setState(() => _autoSaveOn = val); _saveSetting('autoSaveOn', val); }),
              ),
              const SizedBox(height: 32),
              _buildSectionTitle(t('sec_personal')),
              _buildModernSettingsCard(
                icon: Icons.dark_mode_rounded,
                iconColor: Colors.deepPurple,
                title: t('dark_mode'),
                subtitle: t('dark_mode_sub'),
                trailing: Switch(value: _darkModeOn, activeColor: Colors.deepPurple[200], onChanged: (val) { setState(() => _darkModeOn = val); _saveSetting('darkModeOn', val); }),
              ),
              const SizedBox(height: 12),
              _buildModernSettingsCard(
                icon: Icons.language_rounded,
                iconColor: Colors.teal,
                title: t('lang_title'),
                subtitle: t('lang_sub'),
                trailing: DropdownButton<String>(
                  value: _selectedLanguage,
                  underline: const SizedBox(),
                  dropdownColor: _darkModeOn ? const Color(0xFF2C2C2C) : Colors.white,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: _darkModeOn ? Colors.tealAccent : Colors.teal),
                  items: ['Tiếng Việt', 'English', '日本語'].map((String value) => DropdownMenuItem<String>(value: value, child: Text(value))).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) { setState(() => _selectedLanguage = newValue); _saveSetting('language', newValue); }
                  },
                ),
              ),
              const SizedBox(height: 32),
              _buildSectionTitle(t('sec_other')),
              _buildModernSettingsCard(
                icon: Icons.star_rounded,
                iconColor: Colors.amber,
                title: t('highscore'),
                subtitle: t('highscore_sub'),
                trailing: const Text('3500', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.amber)),
              ),
              const SizedBox(height: 12),

              // NÚT XÓA ĐÃ ĐƯỢC NÂNG CẤP ĐỂ DỄ BẤM HƠN
              _buildModernSettingsCard(
                icon: Icons.delete_forever_rounded,
                iconColor: Colors.redAccent,
                title: t('reset_title'),
                subtitle: t('reset_sub'),
                trailing: IconButton(
                  icon: const Icon(Icons.refresh_rounded, color: Colors.redAccent),
                  onPressed: _showResetConfirmationDialog, // Bấm vào icon cũng hiện
                ),
                onTap: _showResetConfirmationDialog, // Bấm vào thẻ cũng hiện
              ),

              const SizedBox(height: 40),
              Center(child: Text('${t('version')} 1.0.0', style: const TextStyle(color: Colors.grey))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 12),
      child: Text(title.toUpperCase(), style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _darkModeOn ? Colors.grey[400] : Colors.blueGrey)),
    );
  }

  Widget _buildModernSettingsCard({required IconData icon, required Color iconColor, required String title, required String subtitle, required Widget trailing, VoidCallback? onTap}) {
    final cardColor = _darkModeOn ? const Color(0xFF1E1E1E) : Colors.white;
    final titleColor = _darkModeOn ? Colors.white : Colors.black87;
    final subtitleColor = _darkModeOn ? Colors.grey[400] : Colors.grey[600];

    return Card(
      elevation: 1,
      margin: EdgeInsets.zero,
      color: cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(backgroundColor: iconColor.withOpacity(0.1), child: Icon(icon, color: iconColor)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17, color: titleColor)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: TextStyle(color: subtitleColor, fontSize: 13)),
                  ],
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVolumeCard() {
    final cardColor = _darkModeOn ? const Color(0xFF1E1E1E) : Colors.white;
    final titleColor = _darkModeOn ? Colors.white : Colors.black87;

    return Card(
      elevation: 1,
      margin: EdgeInsets.zero,
      color: cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.graphic_eq_rounded, color: _darkModeOn ? Colors.grey[400] : Colors.blueGrey),
                const SizedBox(width: 12),
                Text(t('volume_title'), style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: titleColor)),
                const Spacer(),
                Text('${_volume.round()}%', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
              ],
            ),
            const SizedBox(height: 8),
            Slider(value: _volume, min: 0, max: 100, activeColor: Colors.blueAccent, onChanged: (val) { setState(() => _volume = val); }, onChangeEnd: (val) { _saveSetting('volume', val); }),
          ],
        ),
      ),
    );
  }
}