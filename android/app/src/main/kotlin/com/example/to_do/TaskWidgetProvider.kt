package com.example.to_do

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.view.View
import android.widget.RemoteViews
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

class TaskWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (widgetId in appWidgetIds) {
            updateWidget(context, appWidgetManager, widgetId)
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        
        if (intent.action == AppWidgetManager.ACTION_APPWIDGET_UPDATE ||
            intent.action == "es.antonborri.home_widget.action.UPDATE") {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val widgetIds = appWidgetManager.getAppWidgetIds(
                android.content.ComponentName(context, TaskWidgetProvider::class.java)
            )
            for (widgetId in widgetIds) {
                updateWidget(context, appWidgetManager, widgetId)
            }
        }
    }

    private fun updateWidget(
        context: Context,
        appWidgetManager: AppWidgetManager,
        widgetId: Int
    ) {
        val views = RemoteViews(context.packageName, R.layout.task_widget)

        // Click to open app
        val launchIntent = context.packageManager.getLaunchIntentForPackage(context.packageName)
        if (launchIntent != null) {
            val pendingIntent = PendingIntent.getActivity(
                context, 0, launchIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.widget_container, pendingIntent)
        }

        try {
            val prefs = context.getSharedPreferences("HomeWidgetPreferences", Context.MODE_PRIVATE)
            val totalCount = prefs.getInt("total_count", 0)
            val completedCount = prefs.getInt("completed_count", 0)

            // Date
            val dateFormat = SimpleDateFormat("EEE, MMM dd", Locale.getDefault())
            views.setTextViewText(R.id.widget_date, dateFormat.format(Date()))
            views.setTextViewText(R.id.widget_count, "$completedCount/$totalCount tasks")

            // Tasks
            val taskTitleIds = arrayOf(R.id.task_title_0, R.id.task_title_1, R.id.task_title_2, R.id.task_title_3)
            var hasVisibleTask = false

            for (i in 0..3) {
                val taskTitle = prefs.getString("task_$i", "") ?: ""
                val taskCompleted = prefs.getBoolean("task_${i}_completed", false)

                if (taskTitle.isNotEmpty()) {
                    hasVisibleTask = true
                    views.setViewVisibility(taskTitleIds[i], View.VISIBLE)
                    
                    val prefix = if (taskCompleted) "✓ " else "• "
                    views.setTextViewText(taskTitleIds[i], prefix + taskTitle)
                    
                    if (taskCompleted) {
                        views.setTextColor(taskTitleIds[i], 0xFF9CA3AF.toInt())
                    } else {
                        views.setTextColor(taskTitleIds[i], 0xFF374151.toInt())
                    }
                } else {
                    views.setViewVisibility(taskTitleIds[i], View.GONE)
                }
            }

            // Empty state
            if (hasVisibleTask) {
                views.setViewVisibility(R.id.empty_state, View.GONE)
            } else {
                views.setViewVisibility(R.id.empty_state, View.VISIBLE)
                if (totalCount > 0 && completedCount == totalCount) {
                    views.setTextViewText(R.id.empty_state, "All done! 🎉")
                } else {
                    views.setTextViewText(R.id.empty_state, "No tasks for today")
                }
            }

        } catch (e: Exception) {
            views.setTextViewText(R.id.widget_date, "Today")
            views.setTextViewText(R.id.widget_count, "Tap to open")
        }

        appWidgetManager.updateAppWidget(widgetId, views)
    }
}
