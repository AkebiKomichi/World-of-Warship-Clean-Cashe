@echo off
chcp 936 >nul
setlocal enabledelayedexpansion
title ս������ cef_cache ������������

rem ======================= ������ =======================
rem ��Ϸ��װ��Ŀ¼����·����ͬ�����޸�������һ�У�
set "ROOT=D:\games\World_of_Warships_CN360"
rem =======================================================

echo ==========================================================
echo        ս�����磨360 �����棩cef_cache ������������
echo ==========================================================
echo.
echo  Ŀ��Ŀ¼ : %ROOT%
echo  �������� : ���� profile �ļ����µ� cef_cache �ļ���
echo             ����ֻ����ϵͳ�����ء������ļ������ļ��У�
echo.

rem ---------- ����Ƿ��Թ���Ա�������� ----------
net session >nul 2>&1
if %errorlevel%==0 (
    echo  [��ʾ] ��ǰ�ԡ�����Ա���������С�
) else (
    echo  [��ʾ] ��ǰδ�Թ���Ա�������С�
    echo         ����ɾ��ʧ�ܣ����Ҽ����ű���ѡ��"�Թ���Ա��������"��
)
echo.

rem ---------- �����ϷĿ¼�Ƿ���� ----------
if not exist "%ROOT%\" (
    echo  [����] δ�ҵ���ϷĿ¼��
    echo         %ROOT%
    echo.
    echo  ���ü��±��༭���ű����޸� ROOT ����Ϊʵ�ʰ�װ·�������ԡ�
    echo.
    pause
    exit /b 1
)

rem ---------- ͳ�Ʊ��� ----------
set "PROFILE_COUNT=0"
set "CACHE_COUNT=0"
set "DEL_OK=0"
set "DEL_FAIL=0"

echo  [1/3] ������������ profile �ļ��� ...
echo.

rem ---------- ��һ�����ݹ�������� profile Ŀ¼ ----------
for /d /r "%ROOT%" %%P in (profile) do (
    rem ����У�飺ȷ��Ŀ¼��ȷΪ profile�����Դ�Сд��
    if /i "%%~nxP"=="profile" (
        set /a PROFILE_COUNT+=1
        echo     [�ҵ�] profile Ŀ¼: %%P

        rem ---------- �ڶ������ж������Ƿ���� cef_cache ----------
        if exist "%%P\cef_cache" (
            set /a CACHE_COUNT+=1
            echo           [����] cef_cache �ļ��У��������� ...

            rem ---------- ��������������Բ�ɾ������Ŀ¼�� ----------
            attrib -r -s -h "%%P\cef_cache" /d >nul 2>nul
            attrib -r -s -h "%%P\cef_cache\*" /s /d >nul 2>nul
            del /f /a /s /q "%%P\cef_cache\*" >nul 2>nul
            rd /s /q "%%P\cef_cache" >nul 2>nul

            rem ---------- ��֤ɾ����� ----------
            if exist "%%P\cef_cache" (
                set /a DEL_FAIL+=1
                echo           [ʧ��] δ����ȫɾ��: %%P\cef_cache
                echo                  ��ر���Ϸ���Թ���Ա�����������С�
            ) else (
                set /a DEL_OK+=1
                echo           [�ɹ�] ��ɾ��: %%P\cef_cache
            )
        )
    )
)

echo.
echo ==========================================================
echo        �������
echo ==========================================================
echo   �������� profile �ļ��� : !PROFILE_COUNT! ��
echo   ���ֵ� cef_cache �ļ��� : !CACHE_COUNT! ��
echo   �ɹ�ɾ��                : !DEL_OK! ��
echo   ɾ��ʧ��                : !DEL_FAIL! ��
echo ==========================================================
echo.
echo  ˵����cef_cache ����Ϸ��Ƕ��������棬ɾ������Զ��ؽ���
echo        ��Ӱ����Ϸ�������˺����ݡ�
echo.
pause
endlocal
exit /b 0
