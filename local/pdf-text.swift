import Foundation
import PDFKit
guard CommandLine.arguments.count == 2, let doc = PDFDocument(url: URL(fileURLWithPath: CommandLine.arguments[1])), doc.pageCount > 0, !doc.isLocked else { exit(2) }
var missing = [Int]()
var result = ""
for i in 0..<doc.pageCount {
  let text = doc.page(at: i)?.string?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
  if text.isEmpty { missing.append(i+1) }
  result += "\n[Trang \(i+1)]\n" + (text.isEmpty ? "[KHÔNG CÓ LỚP CHỮ; CHƯA ĐỌC ĐƯỢC NỘI DUNG ẢNH]" : text)
  if result.utf8.count > 1000000 { exit(3) }
}
if missing.count == doc.pageCount { exit(4) }
if !missing.isEmpty { result += "\nCẢNH BÁO: Các trang không có lớp chữ: \(missing). Không suy diễn nội dung.\n" }
print(result)