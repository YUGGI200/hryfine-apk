import com.yugg.backup.YuggPreview;

/** JVM unit tests for YuggPreview.decideAnalog() covering custom analog, mall dial, digital, and app restart. */
public class TestPreviewPolicy {
    private static int pass = 0;
    private static int fail = 0;

    private static void eq(String name, Object expected, Object actual) {
        if (expected.equals(actual)) {
            pass++;
            System.out.println("PASS: " + name + " -> " + actual);
        } else {
            fail++;
            System.out.println("FAIL: " + name + " expected=" + expected + " actual=" + actual);
        }
    }

    public static void main(String[] args) {
        long A = 120000L;

        // 1. Custom analog slot 0x9FA1 ("a19f" LE / "9fa1" BE)
        eq("Custom analog 0x9FA1 LE locks", YuggPreview.DECISION_TRUE_LOCK,
                YuggPreview.decideAnalog(true, "a19f", null, "a19f", "1234", 500, A));
        eq("Custom analog 0x9FA1 BE locks", YuggPreview.DECISION_TRUE_LOCK,
                YuggPreview.decideAnalog(true, "9FA1 ", null, "a19f", "1234", 500, A));

        // 2. Regression test for v14-v20 BUG 1: watch still reports pre-push code right after send
        eq("Analog stale pre-push within ACCEPT_MS waits (no deactivate!)", YuggPreview.DECISION_FALSE_NOOP,
                YuggPreview.decideAnalog(true, "1234", null, "a19f", "1234", 200, A));
        eq("Analog stale pre-push past ACCEPT_MS deactivates", YuggPreview.DECISION_FALSE_DEACTIVATE,
                YuggPreview.decideAnalog(true, "1234", null, "a19f", "1234", A + 1, A));

        // 3. Watch reports a brand-new code after analog push (firmware remaps IDs)
        eq("Analog new code within ACCEPT_MS locks", YuggPreview.DECISION_TRUE_LOCK,
                YuggPreview.decideAnalog(true, "7788", null, "a19f", "1234", 5000, A));
        eq("Analog new code past ACCEPT_MS deactivates", YuggPreview.DECISION_FALSE_DEACTIVATE,
                YuggPreview.decideAnalog(true, "7788", null, "a19f", "1234", A + 1, A));

        // 4. Custom analog using Dial Mall template (slot 0, e.g. Nomos = "3412")
        eq("Template analog matches mall code & locks (shows uploaded pic, not Nomos)", YuggPreview.DECISION_TRUE_LOCK,
                YuggPreview.decideAnalog(true, "3412", null, "1234", "1234", 500, A));

        // 5. App restart: acode persisted on disk, watch reports same code
        eq("App restart with locked custom analog 0x9FA1 keeps showing custom face", YuggPreview.DECISION_TRUE_KEEP,
                YuggPreview.decideAnalog(true, "a19f", "a19f", "a19f", "1234", 9999999L, A));
        eq("App restart with locked template analog keeps showing custom face", YuggPreview.DECISION_TRUE_KEEP,
                YuggPreview.decideAnalog(true, "3412", "3412", "1234", "1234", 9999999L, A));
        eq("App restart with null code does not deactivate or claim analog", YuggPreview.DECISION_FALSE_NOOP,
                YuggPreview.decideAnalog(true, null, "a19f", "a19f", "1234", 9999999L, A));

        // 6. Switch to Mall dial while analog was locked
        eq("Switch to different mall dial deactivates analog", YuggPreview.DECISION_FALSE_DEACTIVATE,
                YuggPreview.decideAnalog(true, "5566", "a19f", "a19f", "1234", 5000, A));

        // 7. Digital custom slot 0x9FA2 ("a29f" LE / "9fa2" BE)
        eq("Digital 0x9FA2 LE immediately deactivates unlocked analog", YuggPreview.DECISION_FALSE_DEACTIVATE,
                YuggPreview.decideAnalog(true, "a29f", null, "a19f", "1234", 500, A));
        eq("Digital 0x9FA2 BE immediately deactivates unlocked analog", YuggPreview.DECISION_FALSE_DEACTIVATE,
                YuggPreview.decideAnalog(true, "9FA2", null, "a19f", "1234", 500, A));
        eq("Digital 0x9FA2 deactivates locked analog", YuggPreview.DECISION_FALSE_DEACTIVATE,
                YuggPreview.decideAnalog(true, "a29f", "a19f", "a19f", "1234", 500, A));
        eq("After digital sent (act=false), never shows analog", YuggPreview.DECISION_FALSE_NOOP,
                YuggPreview.decideAnalog(false, "a19f", "a19f", "a19f", "1234", 0, A));

        // 8. Missing pre-push baseline
        eq("Unknown pre-push stores baseline without deactivating", YuggPreview.DECISION_FALSE_SAVE_PRE,
                YuggPreview.decideAnalog(true, "1234", null, "a19f", null, 500, A));

        // 9. Null code before lock
        eq("Null code within ACCEPT_MS waits", YuggPreview.DECISION_FALSE_NOOP,
                YuggPreview.decideAnalog(true, null, null, "a19f", "1234", 500, A));
        eq("Null code past ACCEPT_MS deactivates", YuggPreview.DECISION_FALSE_DEACTIVATE,
                YuggPreview.decideAnalog(true, null, null, "a19f", "1234", A + 1, A));

        System.out.println("SUMMARY: pass=" + pass + " fail=" + fail);
        if (fail != 0) System.exit(1);
    }
}
