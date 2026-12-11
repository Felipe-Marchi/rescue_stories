import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

// Baixa temporariamente a imagem da URL e dispara a folha nativa de compartilhamento do celular com o texto.
Future<void> shareAnimalImageWithText({
  required String imageUrl,
  required String text,
}) async {
  try {
    if (imageUrl.isNotEmpty) {
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        final tempDir = await getTemporaryDirectory();
        final filePath = '${tempDir.path}/share_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);

        await Share.shareXFiles(
          [XFile(filePath)],
          text: text,
        );
        return;
      }
    }
    await Share.share(text);
  } catch (e) {
    await Share.share(text);
  }
}