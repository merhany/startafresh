# 자산 손익 계산기

맥북과 아이폰에서 같은 이메일로 로그인하면 원금, 현재 자산, 직전 자산 기준을 함께 사용합니다. 계산할 때 바뀐 값은 로그인된 계정의 비공개 행에 자동 저장됩니다.

## Supabase 연결

1. `supabase/schema.sql`을 Supabase SQL Editor에서 한 번 실행합니다.
2. Auth URL 설정에 사이트 주소와 로그인 후 돌아올 주소를 등록합니다.
3. `supabase-config.js`의 `url`과 `anonKey`에 프로젝트 URL과 Publishable (anon) key를 입력합니다.
4. 이 폴더를 HTTPS 호스팅에 배포합니다.

로그인은 Supabase 기본 이메일 링크를 사용합니다. 맥북과 아이폰에서 같은 이메일을 사용하세요.

앱에는 공개용 Publishable (anon) key만 둡니다. `service_role` 또는 Secret key는 넣지 않습니다. 표에는 계정별 행 보안(RLS)이 설정돼 있습니다.
