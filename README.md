# 틀뢴공대 공격대 스케줄

이 저장소는 별도 빌드 과정 없이 `index.html` 한 파일을 그대로 배포하는 정적 웹 앱입니다.

## GitHub에 그대로 복사해서 올리는 방법

터미널이나 `git apply` 명령은 필요하지 않습니다.

1. GitHub에서 새 저장소를 만듭니다.
2. **Add file → Create new file**을 누릅니다.
3. 파일 이름에 `index.html`을 입력합니다.
4. 이 저장소의 [`index.html`](./index.html)을 열고 **Raw**를 누른 뒤, 표시되는 HTML 전체를 복사하여 GitHub 편집기에 붙여 넣습니다.
5. 첫 줄이 `<!DOCTYPE html>`이고 마지막 줄이 `</html>`인지 확인합니다.
6. **Commit changes**를 누릅니다.
7. GitHub 저장소의 **Settings → Pages → Build and deployment**에서 다음과 같이 선택합니다.
   - Source: `Deploy from a branch`
   - Branch: 업로드한 브랜치의 `/ (root)`
8. **Save**를 누르고 GitHub Pages 주소가 만들어질 때까지 기다립니다.

복사해야 하는 파일은 **`index.html` 하나뿐**입니다. PR의 `diff`, 터미널 명령, `README.md`, `scripts` 폴더 내용은 HTML 편집기에 붙여 넣지 않습니다.

## 로컬 파일로 배포하는 방법

1. 저장소에서 **Raw 파일**인 `index.html`을 받습니다.
2. 배포 대상의 기존 HTML 파일을 Raw 파일 전체 내용으로 교체합니다.
3. 배포 전에 아래 검사를 실행합니다.

   ```bash
   ./scripts/validate-index.sh
   ```

4. 배포된 페이지 소스의 첫 줄이 정확히 `<!DOCTYPE html>`인지 확인합니다.

> `git apply`, `diff --git`, `@@`, `EOF`가 포함된 내용은 HTML이 아니라 변경사항을 적용하기 위한 **패치 명령문**입니다. 해당 내용을 웹 편집기나 `index.html`에 붙여 넣으면 브라우저가 명령문과 변경 전·후 HTML을 일반 텍스트로 표시합니다.

## 데이터 저장 구조

- 일정은 수요일을 시작일로 하는 `YYYY-MM-DD` 주차 키를 사용합니다.
- 각 날짜의 두 시간대는 배열 인덱스 `0`, `1`에 저장하며 화면에는 각각 `점심`, `저녁`으로 표시합니다.
- 멤버 메모는 입력이 멈춘 뒤 자동 저장되며 상단 저장 버튼으로도 전체 공통 데이터를 저장할 수 있습니다.
