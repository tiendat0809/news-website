package utils;

import java.util.Date;
import java.util.concurrent.TimeUnit;

public class TimeUtils {

    public static String timeAgo(Date date) {
        long diff = System.currentTimeMillis() - date.getTime();

        long minutes = TimeUnit.MILLISECONDS.toMinutes(diff);
        if (minutes < 60) return minutes + " phút trước";

        long hours = TimeUnit.MILLISECONDS.toHours(diff);
        if (hours < 24) return hours + " giờ trước";

        long days = TimeUnit.MILLISECONDS.toDays(diff);
        return days + " ngày trước";
    }
}
