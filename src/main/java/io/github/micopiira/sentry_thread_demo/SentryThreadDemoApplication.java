package io.github.micopiira.sentry_thread_demo;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class SentryThreadDemoApplication {

	public static void main(String[] args) {
		SpringApplication.run(SentryThreadDemoApplication.class, args).close();
	}

}
