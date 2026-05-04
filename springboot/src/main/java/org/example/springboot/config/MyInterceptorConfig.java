package org.example.springboot.config;

import org.example.springboot.util.FileUtil;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.nio.file.Path;

@Configuration
public class MyInterceptorConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        String newImgFolderPath = Path.of(System.getProperty("user.dir"), "img").toAbsolutePath().toString();
        String legacyImgFolderPath = Path.of(FileUtil.FILE_BASE_PATH, "img").toAbsolutePath().toString();
        registry.addResourceHandler("/api/img/**")
                .addResourceLocations("file:" + newImgFolderPath + "/", "file:" + legacyImgFolderPath + "/");

        registry.addResourceHandler("doc.html")
                .addResourceLocations("classpath:/META-INF/resources/");
        registry.addResourceHandler("swagger-ui.html")
                .addResourceLocations("classpath:/META-INF/resources/");
        registry.addResourceHandler("/webjars/**")
                .addResourceLocations("classpath:/META-INF/resources/webjars/");
    }


}
