---
type: meta
tags: [meta, conventions]
created: 2026-05-28
updated: 2026-05-28
---

# Conventions

> Rulebook cho Minh và mọi AI assistant khi làm việc với vault này.
> **Đọc file này TRƯỚC khi tạo / sửa / di chuyển bất cứ note nào.**

## 1. Folder semantics (PARA + Zettelkasten hybrid)

| Folder | Dùng cho | Lifetime |
|---|---|---|
| `00-Meta/` | Conventions, MOCs, vault config | Permanent |
| `10-Inbox/` | Quick capture chưa phân loại — **xử lý trong 7 ngày** | Transient |
| `20-Daily/YYYY/MM/` | Daily notes (1 file/ngày) | Permanent |
| `30-Notes/` | Atomic notes (Zettelkasten) — kiến thức đã refined | Permanent |
| `40-Projects/Active/` | Project có deadline, đang chạy | Đến khi xong |
| `40-Projects/Someday/` | Project muốn làm nhưng chưa start | Long-lived |
| `50-Areas/` | Trách nhiệm dài hạn (role, health, finance) | Permanent |
| `60-Resources/` | Reference material theo topic (tech, books, ...) | Permanent |
| `70-People/` | 1 file / 1 người | Permanent |
| `80-Archive/` | Project đã xong / area không còn liên quan | Cold storage |
| `99-Templates/` | Templater / Templates core | Permanent |
| `_attachments/` | Images, PDFs, files đính kèm | Permanent |

**Quyết định nhanh "note này đi đâu?"**
- Có deadline / outcome cụ thể? → `40-Projects/`
- Trách nhiệm liên tục không có endpoint? → `50-Areas/`
- Kiến thức tham khảo, không thuộc ai? → `60-Resources/` hoặc `30-Notes/`
- Atomic idea (1 concept, có thể link liên kết)? → `30-Notes/`
- Chưa biết? → `10-Inbox/`, triage sau.

## 2. Note types (sub-folder của `30-Notes/`)

- **concepts/** — 1 ý tưởng / khái niệm độc lập (vd: "React Server Components")
- **patterns/** — kiến trúc / design pattern lặp lại (vd: "Compound Component Pattern")
- **how-to/** — hướng dẫn step-by-step (vd: "Setup Next.js với Tailwind")
- **insights/** — observation, "aha moment", learning từ thực tế
- **snippets/** — code reusable, gist, command hữu ích

## 3. Naming convention

- **Filename**: `kebab-case.md`, không space, không emoji, không dấu tiếng Việt.
  - ✅ `react-server-components.md`
  - ❌ `React Server Components.md` / `react_server_components.md` / `📚-rsc.md`
- **MOCs** (exception): có emoji prefix để dễ nhận: `🏠-Home.md`, `💼-Work.md`.
- **Daily**: `YYYY-MM-DD.md` (vd: `2026-05-28.md`).
- **People**: `firstname-lastname.md` (English transliteration nếu cần).

## 4. Frontmatter

**Bắt buộc:**
```yaml
---
type: concept | pattern | how-to | insight | snippet | project | person | daily | book | meta | moc
tags: [domain/sub, status/something]
created: YYYY-MM-DD
---
```

**Optional (tùy type):**
- `updated: YYYY-MM-DD` — update khi sửa lớn
- `status: active | done | archived | someday` — cho project
- `source: <url or citation>` — cho note từ external content
- `aliases: [other names]` — cho concept có nhiều tên
- `related: [[note-1]], [[note-2]]` — explicit related links

## 5. Linking rules

- **Luôn dùng `[[wikilinks]]`**, không markdown links (`[text](path)`) — Obsidian xử lý refactor tốt hơn.
- **Link theo chiều `child → parent`** (atomic note → MOC), không ngược lại trong note body. MOC có own danh sách.
- Khi link đến note chưa tồn tại: cứ link, tạo placeholder sau. **Không** kẹt vì phải tạo file trước.
- Link đến section: `[[note-name#Heading]]`.
- Block reference khi cần quote chính xác: `[[note-name^block-id]]`.

## 6. Tag taxonomy

**Prefix theo nhóm, max 3 cấp:**

- `#tech/frontend`, `#tech/wordpress`, `#tech/ai-tools`, `#tech/devops`
- `#area/health`, `#area/finance`, `#area/family`, `#area/career`
- `#role/team-lead`, `#role/dev`
- `#status/active`, `#status/done`, `#status/blocked`, `#status/someday`
- `#type/insight`, `#type/decision` — bổ sung cho frontmatter `type`
- `#mood/...` chỉ trong daily notes

**Không dùng:**
- Tag generic: `#important`, `#todo` (dùng task syntax `- [ ]` thay vào đó).
- Tag trùng folder name (đã có folder rồi).

## 7. Daily note workflow

1. Sáng: tạo daily note từ template `_daily` (Templater hotkey).
2. Capture trong ngày: brain dump → daily note section "Notes".
3. Cuối ngày (3-5 phút):
   - Task chưa xong → carry forward hoặc move sang project.
   - Idea đáng giữ → tạo atomic note trong `30-Notes/` và link từ daily.
   - Junk → để đó, không xóa.
4. Daily note **không cần đẹp**, là raw log. Refined knowledge sống ở `30-Notes/`.

## 8. Snippet & code blocks

- Luôn có language tag: ` ```ts `, ` ```bash `, ` ```php `.
- Snippet quan trọng → file riêng trong `30-Notes/snippets/` với frontmatter `source:` link gốc.
- Inline code: backticks. Block code: triple backticks.

## 9. Privacy — KHÔNG bao giờ commit

- Credentials, API keys, tokens, passwords (kể cả ví dụ).
- Số tài khoản ngân hàng, thẻ tín dụng, CCCD/passport.
- NDA content, salary cụ thể (range OK), client confidential details.
- Health records cụ thể (general notes về health habit OK).
- Đường nhà / số điện thoại cá nhân của người khác.

Nếu cần lưu sensitive info → ngoài vault (1Password, encrypted note app).

## 10. AI assistant guidelines

Khi user yêu cầu tạo / sửa note, AI **phải**:

1. **Đọc file này trước** nếu chưa đọc trong session hiện tại.
2. **Hỏi loại note** nếu user không nói rõ (concept? pattern? how-to?).
3. **Dùng template tương ứng** từ `99-Templates/`, không tự bịa cấu trúc.
4. **Confirm folder đích** trước khi `Write` nếu user không chỉ định.
5. **Không tạo daily note thay user** trừ khi được yêu cầu rõ.
6. **Khi sửa note hiện tại**: giữ frontmatter `created` nguyên, update `updated`.
7. **Khi rename**: dùng Obsidian rename (qua user) để link không vỡ; nếu phải đổi qua bash, chạy `grep -r` để fix wikilinks.
8. **Không tự ý xóa** note — move sang `80-Archive/` và đổi `status: archived`.
9. **Ngôn ngữ note**: theo ngôn ngữ user dùng trong content. Tiếng Việt OK, tiếng Anh OK, mix OK. Filename luôn English.
10. **Style note**: terse, bullet, dễ scan. Tránh prose dài dòng. Code over explanation.

## 11. Refactor & maintenance

- Mỗi tháng: review `10-Inbox/` — empty hoặc gần empty.
- Mỗi quý: review `40-Projects/Active/` — archive cái đã xong.
- Khi 1 note > 500 dòng: cân nhắc split thành nhiều atomic notes.
- Khi 1 folder có > 50 files: tạo MOC cho folder đó.

---

**Cập nhật file này** khi convention thay đổi. Bump `updated:` trong frontmatter.
