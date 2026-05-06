package com.example.btvvss9bt4.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ViewControllerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import org.springframework.web.servlet.view.JstlView;

/**
 * Web configuration for Spring MVC
 * Configures view resolver for JSP pages and other web settings
 */
@Configuration
public class WebConfig implements WebMvcConfigurer {

    /**
     * Configure view resolver for JSP pages
     */
    @Bean
    public InternalResourceViewResolver viewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setViewClass(JstlView.class);
        resolver.setPrefix("/WEB-INF/views/");
        resolver.setSuffix(".jsp");
        return resolver;
    }

    /**
     * Configure simple view controllers
     */
    @Override
    public void addViewControllers(ViewControllerRegistry registry) {
        // Root URL redirects to registration step 1
        registry.addViewController("/").setViewName("forward:/registration/step1");
        
        // Add other simple controllers if needed
        registry.addViewController("/home").setViewName("forward:/registration/step1");
    }
}
