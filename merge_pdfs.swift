import Foundation
import PDFKit
// Usage: swift merge.swift OUTPUT.pdf IN1.pdf IN2.pdf ...
let a = CommandLine.arguments
guard a.count >= 3 else { print("usage: merge.swift out.pdf in1.pdf in2.pdf ..."); exit(1) }
let out = PDFDocument()
for p in a.dropFirst(2) {
  guard let d = PDFDocument(url: URL(fileURLWithPath: p)) else { print("cannot open \(p)"); exit(1) }
  for i in 0..<d.pageCount { out.insert(d.page(at: i)!, at: out.pageCount) }
}
guard out.write(to: URL(fileURLWithPath: a[1])) else { print("write failed"); exit(1) }
print("Wrote \(a[1]) (\(out.pageCount) pages)")
