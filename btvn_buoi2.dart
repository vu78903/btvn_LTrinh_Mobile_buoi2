import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print('\n================= MENU CHÍNH =================');
    print('1. Giải Bài tập 1 (Xử lý Danh sách số nguyên)');
    print('2. Giải Bài tập 2 (Xử lý Chuỗi)');
    print('0. Thoát chương trình');
    print('==============================================');
    stdout.write('Mời bạn chọn chức năng (0-2): ');

    String? input = stdin.readLineSync();
    switch (input) {
      case '1':
        menuBai1();
        break;
      case '2':
        menuBai2();
        break;
      case '0':
        print('Đã thoát chương trình. Tạm biệt!');
        exit(0);
      default:
        print('Lựa chọn không hợp lệ. Vui lòng chọn lại!');
    }
  }
}

// ================== XỬ LÝ BÀI TẬP 1 ==================
void menuBai1() {
  List<int> danhSach = [];
  bool daTaoDanhSach = false;

  while (true) {
    print('\n--- MENU BÀI TẬP 1 (Danh sách số nguyên) ---');
    print('a. Tạo và xuất danh sách ngẫu nhiên (5-100)');
    print('b. Tính trung bình cộng các số lẻ');
    print('c. Kiểm tra danh sách đối xứng');
    print('d. Kiểm tra danh sách sắp xếp tăng dần');
    print('e. Tìm phần tử lớn nhất (Max)');
    print('f. Tìm số chẵn lớn nhất');
    print('g. Tìm và xóa phần tử nhập từ bàn phím');
    print('0. Quay lại Menu chính');
    stdout.write('Chọn câu hỏi (a, b, c, d, e, f, g) hoặc 0 để quay lại: ');

    String? choice = stdin.readLineSync()?.toLowerCase();

    // Bắt buộc phải tạo danh sách trước khi làm các câu khác
    if (choice != 'a' && choice != '0' && !daTaoDanhSach) {
      print('(!) Vui lòng chọn "a" để tạo danh sách trước!');
      continue;
    }

    switch (choice) {
      case 'a': // Tạo và xuất danh sách
        stdout.write('Nhập số lượng phần tử muốn tạo: ');
        int? n = int.tryParse(stdin.readLineSync() ?? '');
        if (n == null || n <= 0) {
          print('Số lượng không hợp lệ!');
        } else {
          // Tạo ngẫu nhiên từ 5 đến 100: nextInt(max - min + 1) + min
          danhSach = List.generate(n, (_) => Random().nextInt(96) + 5);
          daTaoDanhSach = true;
          print('Danh sách vừa tạo: $danhSach');
        }
        break;

      case 'b': // Trung bình cộng số lẻ
        var soLe = danhSach.where((num) => num % 2 != 0);
        if (soLe.isEmpty) {
          print('Danh sách không có số lẻ.');
        } else {
          double tbCong = soLe.reduce((a, b) => a + b) / soLe.length;
          print('Các số lẻ: $soLe');
          print('Trung bình cộng các số lẻ là: ${tbCong.toStringAsFixed(2)}');
        }
        break;

      case 'c': // Kiểm tra đối xứng
        bool doiXung = true;
        for (int i = 0; i < danhSach.length ~/ 2; i++) {
          if (danhSach[i] != danhSach[danhSach.length - 1 - i]) {
            doiXung = false;
            break;
          }
        }
        print('Danh sách hiện tại: $danhSach');
        print(doiXung ? '-> Đây LÀ danh sách đối xứng.' : '-> Đây KHÔNG PHẢI danh sách đối xứng.');
        break;

      case 'd': // Kiểm tra tăng dần
        bool tangDan = true;
        for (int i = 0; i < danhSach.length - 1; i++) {
          if (danhSach[i] > danhSach[i + 1]) {
            tangDan = false;
            break;
          }
        }
        print('Danh sách hiện tại: $danhSach');
        print(tangDan ? '-> Danh sách ĐƯỢC sắp xếp tăng dần.' : '-> Danh sách KHÔNG được sắp xếp tăng dần.');
        break;

      case 'e': // Tìm Max
        int maxVal = danhSach.reduce(max);
        print('Danh sách hiện tại: $danhSach');
        print('Phần tử lớn nhất trong danh sách là: $maxVal');
        break;

      case 'f': // Tìm số chẵn lớn nhất
        var soChan = danhSach.where((num) => num % 2 == 0);
        if (soChan.isEmpty) {
          print('Danh sách không có số chẵn.');
        } else {
          int maxChan = soChan.reduce(max);
          print('Các số chẵn: $soChan');
          print('Số chẵn lớn nhất là: $maxChan');
        }
        break;

      case 'g': // Tìm và xóa phần tử
        print('Danh sách hiện tại: $danhSach');
        stdout.write('Nhập giá trị cần tìm và xóa: ');
        int? x = int.tryParse(stdin.readLineSync() ?? '');
        if (x != null) {
          if (danhSach.contains(x)) {
            danhSach.removeWhere((item) => item == x);
            print('Đã tìm thấy và xóa tất cả số $x.');
            print('Danh sách sau khi xóa: $danhSach');
          } else {
            print('Không tìm thấy số $x trong danh sách.');
          }
        } else {
          print('Giá trị nhập không hợp lệ.');
        }
        break;

      case '0':
        return; // Quay về main
      default:
        print('Lựa chọn không hợp lệ.');
    }
  }
}

// ================== XỬ LÝ BÀI TẬP 2 ==================
void menuBai2() {
  String str = "";
  bool daNhapChuoi = false;

  while (true) {
    print('\n--- MENU BÀI TẬP 2 (Xử lý Chuỗi) ---');
    print('a. Nhập và xuất chuỗi');
    print('b. Đếm số ký tự nguyên âm');
    print('c. Đếm số từ trong chuỗi');
    print('d. Kiểm tra chuỗi đối xứng');
    print('e. Đảo ngược từ trong chuỗi (Ví dụ: Bò ăn cỏ -> cỏ ăn Bò)');
    print('0. Quay lại Menu chính');
    stdout.write('Chọn câu hỏi (a, b, c, d, e) hoặc 0 để quay lại: ');

    String? choice = stdin.readLineSync()?.toLowerCase();

    if (choice != 'a' && choice != '0' && !daNhapChuoi) {
      print('(!) Vui lòng chọn "a" để nhập chuỗi trước!');
      continue;
    }

    switch (choice) {
      case 'a': // Nhập xuất
        stdout.write('Mời nhập chuỗi: ');
        str = stdin.readLineSync() ?? "";
        daNhapChuoi = true;
        print('Chuỗi bạn vừa nhập: "$str"');
        break;

      case 'b': // Đếm nguyên âm
        // Nguyên âm tiếng Việt/Anh cơ bản: u, e, o, a, i (cả hoa thường)
        // Nếu muốn kỹ hơn có thể thêm ă, â, ê... nhưng ở đây dùng cơ bản
        int count = 0;
        String nguyenAm = "ueoaiUEOAI"; 
        for (int i = 0; i < str.length; i++) {
          if (nguyenAm.contains(str[i])) {
            count++;
          }
        }
        print('Số lượng nguyên âm trong chuỗi: $count');
        break;

      case 'c': // Đếm số từ
        // Dùng trim để bỏ khoảng trắng đầu cuối, split bằng RegExp khoảng trắng
        if (str.trim().isEmpty) {
          print('Chuỗi rỗng, có 0 từ.');
        } else {
          List<String> words = str.trim().split(RegExp(r'\s+'));
          print('Danh sách các từ: $words');
          print('Số lượng từ trong chuỗi: ${words.length}');
        }
        break;

      case 'd': // Kiểm tra đối xứng
        // Bỏ khoảng trắng và viết thường để so sánh chính xác (tuỳ yêu cầu đề)
        // Ở đây làm theo kiểu so sánh ký tự đơn giản
        String reversedStr = str.split('').reversed.join('');
        print('Chuỗi đảo ngược ký tự: "$reversedStr"');
        if (str == reversedStr) {
          print('-> Đây là chuỗi đối xứng.');
        } else {
          print('-> Đây KHÔNG PHẢI chuỗi đối xứng.');
        }
        break;

      case 'e': // Đảo ngược từ
        if (str.trim().isEmpty) {
          print('Chuỗi rỗng, không thể đảo.');
        } else {
          List<String> words = str.trim().split(RegExp(r'\s+'));
          String reversedWords = words.reversed.join(' ');
          print('Chuỗi gốc: "$str"');
          print('Chuỗi sau khi đảo ngược từ: "$reversedWords"');
        }
        break;

      case '0':
        return;
      default:
        print('Lựa chọn không hợp lệ.');
    }
  }
}