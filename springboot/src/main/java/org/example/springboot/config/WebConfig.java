package org.example.springboot.config;

import jakarta.annotation.Resource;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.PathMatchConfigurer;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Web配置类，用于自定义Spring MVC的行为.
 */
@Configuration
public class WebConfig implements WebMvcConfigurer {
    @Resource
    private JwtInterceptor jwtInterceptor;

    @Override
    public void configurePathMatch(PathMatchConfigurer configurer) {
        // 为带有RestController注解的类添加"/api"路径前缀
        // 这意味着所有使用RestController注解的类的映射路径都会自动加上"/api"前缀
        configurer.addPathPrefix("/api", clazz -> clazz.isAnnotationPresent(RestController.class));
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // 添加JWT拦截器，应用于"/api/**"路径下的请求
        registry.addInterceptor(jwtInterceptor)
                // 添加拦截路径模式
                .addPathPatterns("/api/**")
                // 排除不需要拦截的路径模式
                .excludePathPatterns("/api/user/login")  // 登录接口不需要拦截
                .excludePathPatterns("/api/user/forget") // 忘记密码接口不需要拦截
                .excludePathPatterns("/api/user")        // 注册接口不需要拦截（POST /api/user）
                .excludePathPatterns("/api/user/add")         // 用户信息接口不需要拦截        \
                .excludePathPatterns("/api/user/{id}")         // 用户信息接口不需要拦截
                .excludePathPatterns("/api/email/**") // 发送邮件接口不需要拦截
                .excludePathPatterns("/api/img/**")     // 图片资源接口不需要拦截
                .excludePathPatterns("/api/file/**")

                .excludePathPatterns("/api/v3/api-docs/**", "/api/swagger-ui.html", "/api/swagger-ui/**")
                .excludePathPatterns("/api/doc.html","/api/webjars/**","/api/favicon.ico")
                .excludePathPatterns("/api/show/**");

    }




}