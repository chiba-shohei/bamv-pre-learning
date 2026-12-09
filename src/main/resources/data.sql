/* m_user */
INSERT INTO m_user
SELECT
    'US00000001'
    , 'Yuichi Okii'
    , 'hoge'
WHERE
    NOT EXISTS (
        SELECT 1 FROM m_user WHERE user_id='US00000001'
    );

/* t_user */
INSERT INTO m_user
SELECT
    'US00000002'
    , 'Taro Shiken'
    , 'fuga'
WHERE
    NOT EXISTS (
        SELECT 1 FROM m_user WHERE user_id='US00000002'
    );

/* t_follow */
INSERT INTO t_follow
SELECT
    'FL00000001'
    , 'US00000001'
    , 'US00000002'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_follow WHERE follow_id='FL00000001'
    );

/* t_microposts */
INSERT INTO t_micropost
SELECT
    'MP00000001'
    , 'あけましておめでとうございます！今年もよろしくお願いします'
    , 'US00000002'
    , '2023-01-01 00:00:00'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_micropost WHERE micropost_id='MP00000001'
    );

INSERT INTO t_micropost
SELECT
    'MP00000002'
    , '年越しそばを食べそびれたので、今から茹でます'
    , 'US00000002'
    , '2023-01-01 01:00:00'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_micropost WHERE micropost_id='MP00000002'
    );
INSERT INTO t_micropost
SELECT
    'MP00000003'
    , '初詣の列、めっちゃ並んでる！'
    , 'US00000001'
    , '2023-01-01 02:00:00'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_micropost WHERE micropost_id='MP00000003'
    );

INSERT INTO t_micropost
SELECT
    'MP00000004'
    , 'おみくじは中吉でした。「焦らず進めよ」とのこと'
    , 'US00000001'
    , '2023-01-01 03:00:00'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_micropost WHERE micropost_id='MP00000004'
    );
INSERT INTO t_micropost
SELECT
    'MP00000005'
    , '結局まだ起きてる。初日の出を見に行こうかな'
    , 'US00000002'
    , '2023-01-01 04:00:00'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_micropost WHERE micropost_id='MP00000005'
    );
INSERT INTO t_micropost
SELECT
    'MP00000006'
    , '帰宅なう。さすがに冷えた'
    , 'US00000001'
    , '2023-01-01 05:00:00'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_micropost WHERE micropost_id='MP00000006'
    );
INSERT INTO t_micropost
SELECT
    'MP00000007'
    , '海に着いた。日の出まであと少し'
    , 'US00000002'
    , '2023-01-01 06:00:00'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_micropost WHERE micropost_id='MP00000007'
    );
INSERT INTO t_micropost
SELECT
    'MP00000008'
    , 'ベランダから初日の出見えた'
    , 'US00000001'
    , '2023-01-01 07:00:00'
WHERE
    NOT EXISTS (
        SELECT 1 FROM t_micropost WHERE micropost_id='MP00000008'
    );

/* m_sequence */
INSERT INTO m_sequence
SELECT
    'micropost_id'
    , 'MP'
    , 100
WHERE
    NOT EXISTS (
        SELECT 1 FROM m_sequence WHERE id_name ='micropost_id'
    );